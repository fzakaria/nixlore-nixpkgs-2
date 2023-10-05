From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdiff3: segfault on quit
Date: Thu, 05 Oct 2023 20:58:59 +0000
Message-ID: <259257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259257
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
KDiff3 produces a segmentation fault on quitting instead of exiting cleanly.  This makes it unusable as a Git mergetool, because it always reports failure.

### Steps To Reproduce
Steps to reproduce the behavior:
1. From a terminal, run `kdiff3`
2. Dismiss the file-selection dialog.
3. Invoke the "Quit" command via either `Ctrl+Q` or the menu File->Quit

### Expected behavior
Kdiff3 exits cleanly (exit code `0`) and without errors.

### Additional context
This is a regression in `1.10.5`, as the issue is not present in `1.10.4`.

### Notify maintainers
@peterhoeg

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.53, NixOS, 23.11 (Tapir), 23.11.20230917.970a59b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(aidan): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259257
