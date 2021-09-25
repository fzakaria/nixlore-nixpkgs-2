From: "Split7fire" <Split7fire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gobject-introspection fails to crossbuild: tests failing
Date: Sat, 25 Sep 2021 14:14:44 +0000
Message-ID: <139442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139442
X-GitHub-Login: Split7fire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to crosscompile qt5 on linux. I use pkgsCross.mingwW64.buildPackages.qt5.full and pkgsCross.mingwW64.buildPackages.gcc. While gobject-introspection crossbuild fine, gitypelibtest fails. This is output I get:
`GI_TYPELIB_PATH=/build/gobject-introspection-1.68.0/build/gir:/build/gobject-introspection-1.68.0/build/tests:/build/gobject-introspection-1.68.0/build/tests/scanner MALLOC_PERTURB_=73 LD_LIBRARY_PATH=/build/gobject-introspection-1.68.0/build/tests/scanner /build/gobject-introspection-1.68.0/build/tests/repository/gitypelibtest
 ✀  
stderr:

** (process:3454): WARNING **: 13:57:22.620: Failed to load shared library '/nix/store/4ky10n38z8g0834b27xx68mwx8dpjsr9-gobject-introspection-1.68.0/lib/libregress-1.0.so' referenced by the typelib: /nix/store/4ky10n38z8g0834b27xx68mwx8dpjsr9-gobject-introspection-1.68.0/lib/libregress-1.0.so: cannot open shared object file: No such file or directory
` 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start building pkgsCross.mingwW64.buildPackages.qt5.full and pkgsCross.mingwW64.buildPackages.gcc on linux x64.

### Expected behavior
Qt5 crosscompiled fine.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.13.13-zen1, NixOS, 21.05.3314.83413f47809 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3314.83413f47809"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139442
