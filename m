From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mkl.override { enableStatic = true; }
Date: Thu, 20 Apr 2023 13:42:54 +0000
Message-ID: <227267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227267
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```
nix build --expr "with import <nixpkgs> {}; mkl.override { enableStatic = true; }" -I nixpkgs=flake:github:NixOS/nixpkgs/nixos-unstable --impure
```
### Build log
```
@nix { "action": "setPhase", "phase": "installPhase" }
installing
substituteStream(): WARNING: pattern '${MKLROOT}' doesn't match anything in file './opt/intel/oneapi/mkl/2023.0.0/lib/pkgconfig/mkl-dynamic-ilp64-gomp.pc'
...
substituteStream(): WARNING: pattern '../compiler/lib' doesn't match anything in file 'opt/intel/oneapi/mkl/2023.0.0/lib/pkgconfig/mkl-static-lp64-iomp.pc'
install: missing file operand
Try 'install --help' for more information.
```
### Additional context

Build fine on  a40ff9e1b792509cfd227dea77fa50a3e23ff0c4.
Fails on f133968d2c080e96dab2d5c1ae206cc95837eb76.

### Notify maintainers

@bhipple

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.19, NixOS, 23.05 (Stoat), 23.05.20230316.3fe36f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - channels(root): `"nixos"`
 - channels(gard): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227267
