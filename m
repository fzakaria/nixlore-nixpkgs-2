From: "vojtechkral" <vojtechkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 1password CLI and GUI packages have clashing pnames
Date: Tue, 01 Feb 2022 21:26:44 +0000
Message-ID: <157752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157752
X-GitHub-Login: vojtechkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

1password CLI and GUI packages have clashing names. This causes that during an upgrade, the GUI one replaces the CLI one.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `nixos._1password`
2. `nix-env -u`
3. `nixos._1password` gets replaced by `nixos._1password-gui`

### Expected behavior
No conflict.

### Additional context
https://github.com/NixOS/nixpkgs/blob/0f316e4d72daed659233817ffe52bf08e081b5de/pkgs/applications/misc/1password/default.nix#L4
https://github.com/NixOS/nixpkgs/blob/0f316e4d72daed659233817ffe52bf08e081b5de/pkgs/applications/misc/1password-gui/default.nix#L35

### Notify maintainers
@joelburget @marsam

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:25:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                         ^
(use '--show-trace' to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157752
