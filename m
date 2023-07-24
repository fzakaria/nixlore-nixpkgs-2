From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Inkscape 1.3
Date: Mon, 24 Jul 2023 17:45:11 +0000
Message-ID: <245212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245212
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1.  Modify the inkscape.nix file from the Nixpkgs repository to build Inkscape version 1.3.
2.  Run sudo nixos-rebuild switch to build and switch to the new configuration.

### Inkscape 1.3 package
https://gist.github.com/W-Y-R/a28baeca677d7154be4e33eebcae7ac9

### Build log
https://gist.github.com/W-Y-R/c6f60dc9fdd18c7325c766d417775304

### Additional context

The build process for Inkscape 1.3 fails with a ninja error after the 328th build step. The specific error message or cause of the failure isn't clear from the output. The failure causes several dependencies of the build to fail as well, and prevents the system configuration from being updated.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.4, NixOS, 23.05 (Stoat), 23.05.2162.6da4bc6cb07`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - channels(space): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Notify maintainers

@symphorien

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245212
