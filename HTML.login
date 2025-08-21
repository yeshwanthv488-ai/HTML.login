<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Simple Login</title>
  <style>
    /* Basic reset */
    *, *::before, *::after { box-sizing: border-box; }
    body { margin: 0; font-family: system-ui, -apple-system, Segoe UI, Roboto, Arial, sans-serif; background: #f3f4f6; }

    /* Center container */
    .wrap { min-height: 100vh; display: grid; place-items: center; padding: 16px; }

    /* Card */
    .card { width: 100%; max-width: 380px; background: #fff; border-radius: 16px; padding: 24px; box-shadow: 0 10px 25px rgba(0,0,0,0.08); }
    .title { margin: 0 0 4px; font-size: 22px; font-weight: 700; }
    .subtitle { margin: 0 0 20px; color: #6b7280; font-size: 14px; }

    /* Form controls */
    .field { margin-bottom: 14px; }
    label { display: block; margin-bottom: 6px; font-size: 13px; color: #374151; }
    .input-row { position: relative; }
    input[type="text"], input[type="password"] { width: 100%; padding: 12px 40px 12px 12px; border: 1px solid #e5e7eb; border-radius: 10px; font-size: 14px; outline: none; transition: border-color .2s, box-shadow .2s; }
    input[type="text"]:focus, input[type="password"]:focus { border-color: #3b82f6; box-shadow: 0 0 0 4px rgba(59,130,246,0.15); }
    .toggle-btn { position: absolute; right: 8px; top: 50%; transform: translateY(-50%); border: none; background: transparent; cursor: pointer; font-size: 12px; color: #6b7280; padding: 6px 8px; }

    .row { display: flex; align-items: center; justify-content: space-between; gap: 8px; margin: 6px 0 16px; }
    .row label.inline { display: inline-flex; align-items: center; gap: 8px; margin: 0; cursor: pointer; font-size: 13px; color: #374151; }

    .btn { width: 100%; border: none; padding: 12px; border-radius: 10px; font-weight: 600; cursor: pointer; background: #3b82f6; color: white; font-size: 15px; }
    .btn:hover { filter: brightness(1.05); }

    .hint { text-align: center; font-size: 13px; color: #6b7280; margin-top: 14px; }

    /* Small footer */
    .footer { margin-top: 18px; text-align: center; font-size: 12px; color: #9ca3af; }

    /* Error message */
    .error { display: none; background: #fee2e2; color: #991b1b; border: 1px solid #fecaca; padding: 8px 10px; border-radius: 8px; font-size: 13px; margin-bottom: 12px; }
  </style>
</head>
<body>
  <div class="wrap">
    <div class="card">
      <h1 class="title">Welcome back</h1>
      <p class="subtitle">Please sign in to continue</p>

      <!-- Error box (hidden by default) -->
      <div id="errorBox" class="error">Please enter username and password.</div>

      <!-- "action" is where the form will submit; change to your backend URL if needed -->
      <form id="loginForm" action="#" method="post" novalidate>
        <div class="field">
          <label for="username">Username</label>
          <div class="input-row">
            <input id="username" name="username" type="text" placeholder="Enter your username" autocomplete="username" required />
          </div>
        </div>

        <div class="field">
          <label for="password">Password</label>
          <div class="input-row">
            <input id="password" name="password" type="password" placeholder="Enter your password" autocomplete="current-password" required />
            <button type="button" class="toggle-btn" aria-label="Show or hide password" onclick="togglePassword()">Show</button>
          </div>
        </div>

        <div class="row">
          <label class="inline">
            <input type="checkbox" name="remember" /> Remember me
          </label>
          <a href="#" style="font-size:13px; text-decoration:none; color:#3b82f6;">Forgot password?</a>
        </div>

        <button type="submit" class="btn">Sign in</button>
        <p class="hint">No account? <a href="#" style="color:#3b82f6; text-decoration:none;">Create one</a></p>
      </form>

      <div class="footer">Demo page • No real authentication</div>
    </div>
  </div>

  <script>
    // Very simple client-side validation for demo only
    const form = document.getElementById('loginForm');
    const errorBox = document.getElementById('errorBox');
    function togglePassword(){
      const pwd = document.getElementById('password');
      const btn = event.currentTarget;
      if(pwd.type === 'password'){ pwd.type = 'text'; btn.textContent = 'Hide'; }
      else { pwd.type = 'password'; btn.textContent = 'Show'; }
    }
    form.addEventListener('submit', function(e){
      const user = document.getElementById('username').value.trim();
      const pwd = document.getElementById('password').value.trim();
      if(!user || !pwd){
        e.preventDefault();
        errorBox.style.display = 'block';
        return;
      }
      // For demo, stop real submit and show what would be sent
      e.preventDefault();
      alert('Logged in as: ' + user + '\n(This is a demo — no data was sent)');
    });
  </script>
</body>
</html>