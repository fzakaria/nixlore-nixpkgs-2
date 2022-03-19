From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: programs.ccache.packageNames forces derivation builds even when packages are unmodified
Date: Sat, 19 Mar 2022 21:29:50 +0000
Message-ID: <164900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164900
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Any package name listed under [`programs.ccache.packageNames`](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=programs.ccache.packageNames) is built from source even if the package is unmodified or unpatched and can be pulled from a binary cache

### Steps To Reproduce
Steps to reproduce the behavior:
1. Put `"qemu"` in `programs.ccache.packageNames`
2. Rebuild system
3. `qemu` is built from source even though it can just be pulled from the binary cache

### Expected behavior
Packages that aren't modified and don't need to be built from source shouldn't be built from source even if they're listed under `programs.ccache.packageNames`.

### Additional context
I'm patching `qemu` but only for `virtualisation.libvirtd.qemu.package` so I'd like **that** derivation to go through `ccache`. But as far as the `qemu` needed for the default system I would like it to be pulled directly from the binary cache and **not** built from source unnecessarily.

### Notify maintainers
@kira-bruneau
@r-burns

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.11, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220318_8ad485e`
 - channels(root): `"nixos-21.05.3948.d14d83a3691, home-manager-21.05, nixos-unstable-21.11pre320334.82155ff501c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164900
