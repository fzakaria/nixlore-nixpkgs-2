From: "robwhitaker" <robwhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimageTools.wrapType2 produces bad executable (appimage-exec.sh: No such file or directory)
Date: Thu, 25 May 2023 21:35:56 +0000
Message-ID: <234078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234078
X-GitHub-Login: robwhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Packages created via the `appimageTools.wrapType2` builder (and maybe other AppImage wrappers) fail to run the `appimage-exec.sh` script at runtime.

For example, when running the `mudlet` AppImage, I get the output:
```
/nix/store/qphyn01qrw8fnsw7d5s0viffnscv6cb4-mudlet-init: line 19: /home/rob/dotfiles/appimage-exec.sh -w /nix/store/lz1hgsd9nvqpqyns63xh7mpm5q00bmb6-mudlet-extracted --: No such file or directory
```
This occurs because it tries to run `appimage-exec.sh` from whatever directory I'm currently in (e.g. `/home/rob/dotfiles` or `/home/rob/Downloads`) instead of properly looking for the script in the Nix store.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Create an AppImage derivation via `appimageTools.wrapType2`, doesn't matter what the AppImage is.
2. Try to run it.

### Expected behavior

The executable should find `appimage-exec.sh` in the Nix store and therefore run properly.

### Notify maintainers

@prusnak @Atemu

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.29, NixOS, 23.05 (Stoat), 23.05.20230522.c7eb652`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `""`
 - channels(rob): `""`
 - nixpkgs: `/nix/store/18zsdx5bbf2xmxz6babq2qkmaadn0krk-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234078
