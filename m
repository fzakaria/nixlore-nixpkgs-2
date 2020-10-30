From: "paralin" <paralin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aarch64: gtk+3 dependency cairo-xlib not found
Date: Fri, 30 Oct 2020 07:37:41 +0000
Message-ID: <102137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102137
X-GitHub-Login: paralin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Build error trying to compile gtk+3 on aarch64 on nixos 20.09.

```
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency cairo-xlib found: NO (tried pkgconfig)

meson.build:516:97: ERROR: Dependency "cairo-xlib" not found, tried pkgconfig

A full log can be found at /build/gtk+-3.24.21/build/meson-logs/meson-log.txt
builder for '/nix/store/7n7vd6wyanbvza0003jlghyb2p9iadvh-gtk+3-3.24.21.drv' failed with exit code 1
cannot build derivation '/nix/store/wv6gzv8m908s6nfh2r4w7sg52sikk43j-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v0w4fiw0azdk4pnc8si4xcnivzjfc074-emacs-27.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gx4rdziffrki63nnl684winmp9s8ggl9-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pxqf42cn0g17kq11c6xqm4d8937fs636-nixos-system-nixos-20.09pre-git.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pxqf42cn0g17kq11c6xqm4d8937fs636-nixos-system-nixos-20.09pre-git.drv' failed
```

**To Reproduce**
Steps to reproduce the behavior:
1. `cd nixpkgs && git checkout edb26126d98bc` (nixos-20.09)
2. `sudo nixos-rebuild -I nixpkgs=$(pwd) switch`

**Expected behavior**

Build success

**Notify maintainers**

@hedning @worldofpeace @vcunat @lethalman

**Metadata**

 - system: `"aarch64-linux"`
 - host os: `Linux 5.4.72-v8, NixOS, 20.03.git.504f993df9a (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09.1500.edb26126d98"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102137
