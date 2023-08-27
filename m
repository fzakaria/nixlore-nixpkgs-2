From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `rust-bindgen` build fails when missing `nix-support/libcxx-cxxflags`
Date: Sun, 27 Aug 2023 03:11:45 +0000
Message-ID: <251702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251702
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When building `mesa` in a particular way, `rust-bindgen` is given an `llvmPackages.clang` with `libcxx == null`. This causes an error because the script to propagate flags assumes the presence of `nix-support/libcxx-cxxflags`:
```console
building '/nix/store/awgblxgnyx74vb97f9r2wj7605ckjdz5-rust-bindgen-0.66.1.drv'...
/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 3: /nix/store/bd5j5f7hc7b9xd1vvhlwjxvfs50b8iq0-clang-wrapper-15.0.7/nix-support/libcxx-cxxflags: No such file or directory
note: keeping build directory '/tmp/nix-build-rust-bindgen-0.66.1.drv-9'
error: builder for '/nix/store/awgblxgnyx74vb97f9r2wj7605ckjdz5-rust-bindgen-0.66.1.drv' failed with exit code 1
```
This is where the missing file should have been created: https://github.com/NixOS/nixpkgs/blob/5a77c45f2519143e22582285eb0c660be38b104a/pkgs/build-support/cc-wrapper/default.nix#L437-L463

### Steps To Reproduce
Steps to reproduce the behavior:
Honestly, I have no idea what's causing this. Everything I explore in `nix repl` says `llvmPackages_15.clang.libcxx == null`, and `mesa.llvmPackages.clang.libcxx == null` as well.

I'm building the packages in a modified environment:
```nix
import <nixpkgs> {
  localSystem = {
    system = "x86_64-linux";
    gcc.arch = "skylake-avx512";
    gcc.tune = "skylake-avx512";
  };
  config = {
    replaceStdenv = ({ pkgs, ... }: pkgs.ccacheStdenv.override { stdenv = pkgs.gcc13Stdenv; });
    allowUnfree = true;
  };
}
```
### Expected behavior
Either `rust-bindgen` should use `libcxxClang` instead of `clang`, or the script should reflect whether `clang-wrapper-15.0.7/nix-support/libcxx-cxxflags` exists.

### Additional context

I am able to work around it using this overlay:
```nix
final: prev:
{
  rust-bindgen = prev.rust-bindgen.overrideAttrs (finalAttrs: prevAttrs: {
    buildCommand = let clang = prevAttrs.unwrapped.clang; in
      if clang.libcxx == null then
        builtins.replaceStrings
          [ ''export cxxincludes="$(< ${clang}/nix-support/libcxx-cxxflags)"'' ]
          [ "" ]
          prevAttrs.buildCommand
      else
        prevAttrs.buildCommand;
  });
}
```
Possibly related to https://github.com/NixOS/nixpkgs/issues/193430 or https://github.com/NixOS/nixpkgs/issues/34817?

### Notify maintainers

@JohnTitor @Ralith

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.12, NixOS, 23.11 (Tapir), 23.11pre518598.5690c4271f29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251702
