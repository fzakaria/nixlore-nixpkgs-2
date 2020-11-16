From: "grsnl" <grsnl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binutils postFixup is non-portable
Date: Mon, 16 Nov 2020 17:44:19 +0000
Message-ID: <103978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103978
X-GitHub-Login: grsnl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The binutils package has a non-portable postFixup that does not work on darwin platforms. Ordinarily this hook is not active since withAllTargets defaults to false. Trying to build binutils with all targets on darwin fails on this postFixup hook.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-build -E 'with import <nixpkgs> { }; pkgs.binutils-unwrapped.override { withAllTargets = true; }'` on a darwin machine

This results in the following build error:
```
rm: cannot remove '/nix/store/x4vs79vlfzvn61s4hi2kx0kqmsmpfa97-binutils-2.31.1/lib/libbfd-2.31.1.so': No such file or directory
rm: cannot remove '/nix/store/x4vs79vlfzvn61s4hi2kx0kqmsmpfa97-binutils-2.31.1/lib/libopcodes-2.31.1.so': No such file or directory
```
**Expected behavior**
A version of binutils supporting all bfd targets is built

**Additional context**
As a workaround `enableShared` can be set to `false` to avoid the postFixup. The [postFixup](https://github.com/NixOS/nixpkgs/blob/f9dd0f679caa59a2c2d1adfb6ea8f51cb540d542/pkgs/development/tools/misc/binutils/default.nix#L165) should be made portable. I'm not sure if using `${stdEnv.hostPlatform.extensions.sharedLibrary}` instead of `.so` is sufficient.

**Notify maintainers**
@Ericson2314 @vcunat

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixpkgs-20.09pre232923.c925ad564c3"`
 - channels(*): `"nixpkgs-21.03pre251181.dd1b7e377f6"`
 - nixpkgs: `/Users/*/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: binutils-unwrapped
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103978
