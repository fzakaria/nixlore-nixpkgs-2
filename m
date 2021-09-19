From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Desktop files created by Chromium should point to wrapper
Date: Sun, 19 Sep 2021 20:59:32 +0000
Message-ID: <138572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138572
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled the following chromium enterprise policy:

```
  programs.chromium = {
    enable = true;
    extraOpts = {
      WebAppInstallForceList = [
        {
          url = "https://www.google.com/maps";
          default_launch_container = "window";
          create_desktop_shortcut = true;
        }
      ];
    };
  };
```

This created a .desktop file in ~/.local/share/applications. But the command crashes, because it tries to start the unwrapped binary directly from the nix store.

We should try to point Exec at just `chromium` so the wrapper from PATH is used.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138572
