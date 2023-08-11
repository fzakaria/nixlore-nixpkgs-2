From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam hangs on startup, potentially because of Mesa 23.1.4
Date: Fri, 11 Aug 2023 00:28:11 +0000
Message-ID: <248439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248439
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Starting Steam results in the "logging in" window (the one after the updater progress bar but before the main window) working for a moment, then becoming black and then hanging. Even trying to close the window has no effect.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrade to ce5e4a6ef2e59d89a971bc434ca8ca222b9c7f5e (`nixos-unstable`)
2. Reboot (maybe not required?)
3. Run steam
4. It doesn't work

### Expected behavior
Steam should open its main window and be generally usable.

### Additional context

Downgrading Mesa from 23.1.4 to 23.1.3 (reboot maybe required?) makes the issue go away. Not sure if this is directly the cause of the problem though.

GPU: XFX RX 7900 XTX (more Xs => more gooder)

### Notify maintainers

Steam: @jagajaga, @jonringer
Mesa: @primeos, @vcunat

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.9, NixOS, 23.11 (Tapir), 23.11.20230810.ce5e4a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/63s5a8i5vsrf5wkmfzvk5hyiim24p2jr-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248439
