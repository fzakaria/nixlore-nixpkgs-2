From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Sat, 01 Jul 2023 17:30:07 +0000
Message-ID: <239389.c1616012073@nixpkgs.nixlore.dev>
In-Reply-To: <239389@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#issuecomment-1616012073
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot get this working under Wayland either. However, the log is significantly different for me:

```
Jul 01 16:27:56 vm systemd[1]: Starting X11 Server...
Jul 01 16:27:56 vm systemd[1]: Started X11 Server.
Jul 01 16:27:56 vm sddm[36669]: Initializing...
Jul 01 16:27:56 vm sddm[36669]: Starting...
Jul 01 16:27:56 vm sddm[36669]: Logind interface found
Jul 01 16:27:56 vm sddm[36669]: Adding new display...
Jul 01 16:27:56 vm sddm[36669]: Loaded empty theme configuration
Jul 01 16:27:56 vm sddm[36669]: Using VT 1
Jul 01 16:27:56 vm sddm[36669]: Display server started.
Jul 01 16:27:56 vm sddm[36669]: Socket server starting...
Jul 01 16:27:56 vm sddm[36669]: Socket server started.
Jul 01 16:27:56 vm sddm[36669]: Loaded empty theme configuration
Jul 01 16:27:56 vm sddm[36669]: Greeter starting...
Jul 01 16:27:57 vm sddm-helper[36674]: [PAM] Starting...
Jul 01 16:27:57 vm sddm-helper[36674]: [PAM] Authenticating...
Jul 01 16:27:57 vm sddm-helper[36674]: [PAM] returning.
Jul 01 16:27:57 vm sddm[36669]: Greeter session started successfully
Jul 01 16:27:57 vm sddm-helper[36674]: [PAM] Closing session
Jul 01 16:27:57 vm sddm-helper[36674]: [PAM] Ended.
Jul 01 16:27:57 vm sddm[36669]: Auth: sddm-helper exited with 5
Jul 01 16:27:57 vm sddm[36669]: Greeter stopped. SDDM::Auth::HELPER_TTY_ERROR
Jul 01 16:27:57 vm sddm[36669]: Jumping to VT 1
Jul 01 16:27:57 vm sddm[36669]: VT mode didn't need to be fixed
Jul 01 16:27:57 vm sddm[36669]: Socket server stopping...
Jul 01 16:27:57 vm sddm[36669]: Socket server stopped.
Jul 01 16:27:57 vm sddm[36669]: Removing display SDDM::Display(0x6337f0) ...
```

With `x11-user`, it doesn't work either, the errors look the same.
