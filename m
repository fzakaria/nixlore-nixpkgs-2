From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.llvmPackages.libcxxStdenv does not produce static c++ binaries
Date: Thu, 28 Jan 2021 12:10:41 +0000
Message-ID: <111010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111010
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Using `pkgs.pkgsStatic`, it is easily possible to compile static c++ binaries using `-static`.
The same does not seem to work if `stdenv = pkgsStatic.llvmPackages.libcxxStdenv;`.

**To Reproduce**

Minimal working example:
```nix
# static.nix
let
  mainCpp = builtins.toFile "main.cpp" ''
    #include <iostream>
    int main() { std::cout << "hello\n"; }
  '';

  deriv = { stdenv }:
    stdenv.mkDerivation {
      name = "hello-app";
      src = mainCpp;
      unpackPhase = ":";
      buildPhase = "$CXX $src -o hello -static";
      installPhase = "mkdir -p $out/bin && install -m755 hello $out/bin/hello";
    };
  overlay = self: super: {
    hello-app = self.callPackage deriv {};
  };
  nixpkgs = builtins.fetchTarball {
    url = "https://github.com/nixos/nixpkgs/archive/f217c0ea7c148ddc0103347051555c7c252dcafb.tar.gz";
    sha256 = "0cyksxg2lnzxd0pss09rmmk2c2axz0lf9wvgvfng59nwf8dpq2kf";
  };
  pkgs = (import nixpkgs { overlays = [ overlay ]; }).pkgsStatic;
in
{
  hello-static-gcc = pkgs.hello-app;
  hello-static-clang = pkgs.hello-app.override {
    stdenv = pkgs.llvmPackages.libcxxStdenv;
  };
}
```
the gcc derivation works well:
```bash
$ ldd $(nix-build static.nix -A hello-static-gcc)/bin/hello
	not a dynamic executable
```
With clang, the following happens:
```bash
$ nix-build static.nix -A hello-static-clang
# ... lots of output omitted ...
(.text+0x2b4): undefined reference to `__cxa_guard_acquire'
/nix/store/2v3vkva29310005gipcqhdw9hxr57j6l-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: (.text+0x2f2): undefined reference to `__cxa_guard_release'
/nix/store/2v3vkva29310005gipcqhdw9hxr57j6l-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/s1rdpf0z4l4d0m5rsysjl0fna2ayf3db-libc++-7.1.0-x86_64-unknown-linux-musl/lib/libc++.a(future.cpp.o): in function `std::__1::future_error::~future_error()':
(.text+0x2f): undefined reference to `std::logic_error::~logic_error()'
/nix/store/2v3vkva29310005gipcqhdw9hxr57j6l-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/s1rdpf0z4l4d0m5rsysjl0fna2ayf3db-libc++-7.1.0-x86_64-unknown-linux-musl/lib/libc++.a(future.cpp.o):(.data.rel.ro._ZTINSt3__112future_errorE[_ZTINSt3__112future_errorE]+0x10): undefined reference to `typeinfo for std::logic_error'
/nix/store/2v3vkva29310005gipcqhdw9hxr57j6l-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/s1rdpf0z4l4d0m5rsysjl0fna2ayf3db-libc++-7.1.0-x86_64-unknown-linux-musl/lib/libc++.a(future.cpp.o):(.data.rel.ro._ZTVNSt3__112future_errorE[_ZTVNSt3__112future_errorE]+0x20): undefined reference to `std::logic_error::what() const'
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
builder for '/nix/store/h89wg44nxqpf5fxbzkq4lykv4l19rlc3-hello-app-x86_64-unknown-linux-musl.drv' failed with exit code 1
error: build of '/nix/store/h89wg44nxqpf5fxbzkq4lykv4l19rlc3-hello-app-x86_64-unknown-linux-musl.drv' failed
```
Looking at `pkgs/development/compilers/llvm/11/libc++/default.nix` and `pkgs/development/compilers/llvm/11/libc++abi.nix` i see that there is some `enableShared` parametrization which hints at static binaries being possible, but from looking at the code i don't know if that is already supposed to work out of the box or still needs some tweaking.

**Expected behavior**

Using clang with libcxx on c++ programs with `-static` should result in successful compilation of static binaries.

**Notify maintainers**
@vlstill @lovek323 @dtzWill @primeos

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.2750.85abeab48b5 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2750.85abeab48b5, nixos-unstable-21.03pre261422.1a57d96edd1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111010
