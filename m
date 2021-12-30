From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild dry-build` with flakes enabled required root
Date: Thu, 30 Dec 2021 05:44:19 +0000
Message-ID: <152641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152641
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
``` console
$ nixos-rebuild dry-build
warning: updating lock file '/etc/nixos/flake.lock':
• Added input 'nixos-unstable':
    'github:NixOS/nixpkgs/ac169ec6371f0d835542db654a65e0f2feb07838' (2021-12-26)
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/5c37ad87222cfc1ec36d6cd1364514a9efc2f7f2' (2021-12-25)
  → 'github:NixOS/nixpkgs/8588b14a397e045692d0a87192810b6dddf53003' (2021-12-29)
error: opening file '/etc/nixos/flake.lock': Permission denied
(use '--show-trace' to show detailed location information)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable flake and create `flake.nix` file with any inputs for your NixOS
2. Try dry build

### Expected behavior
No root access required for dry build, because it's for testing and shouldn't override nothing

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.3-zen1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11.334797.6979c0e49bb, nixos-unstable-22.05pre340469.cb372c3b888"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152641
