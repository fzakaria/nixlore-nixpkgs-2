From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bintools-wrapper: support `lld`'s `-flavor` argument
Date: Sun, 23 Jul 2023 23:27:25 +0000
Message-ID: <231960.c1646987700@nixpkgs.nixlore.dev>
In-Reply-To: <231960@nixpkgs.nixlore.dev>
References: <231960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960#issuecomment-1646987700
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You are confusing `rustc` flags with `lld` flags, you meant `-flavor xxx`.
> 
> Thanks, updated:
> 
> > > ```shell
> > > #!${runtimeShell}
> > > exec lld -flavor=link "$@"
> > > ```
> 
> > > What goes wrong if you simply tell `rustc` that the script above is "the linker"?
> 
> > So if we say `-C linker-flavor=lld-link -C linker=themodifiedlinker`, it will do `themodifiedlinker -flavor link $*`, therefore passing `-flavor link` twice.
> 
> Simply have the script check for an extra flag and drop it. Since it's guaranteed to be the first flag this is easy to check for. Unlike this PR that would:
> 
> 1. impose no extra complexity burden on unflavored linkers or the rest of nixpkgs.
> 2. not need to parse and scan the entire list of arguments, since it already knows where the argument-in-need of fixing is (see code comment below).

Unfortunately, even if we do this and this works for the ld-wrapper, I am not exactly sure this will work for Rust bootstrap.

As you suggested me in #231951 I went in the rabbit-hole and my understanding is that bootstrapping Rust for the UEFI target will induce the same issue where we need rustc to understand what is the linker flavor to properly produce the libcompiler_builtins.rlib in COFF format, otherwise, it will produce ELF, making all the bootstrap process fails.

We have few knobs here, we usually pass:

```nix
  # We need rust to build rust. If we don't provide it, configure will try to download it.
  # Reference: https://github.com/rust-lang/rust/blob/master/src/bootstrap/configure.py
  configureFlags = let
    setBuild  = "--set=target.${rust.toRustTarget stdenv.buildPlatform}";
    setHost   = "--set=target.${rust.toRustTarget stdenv.hostPlatform}";
    setTarget = "--set=target.${rust.toRustTarget stdenv.targetPlatform}";
    ccForBuild  = "${pkgsBuildBuild.targetPackages.stdenv.cc}/bin/${pkgsBuildBuild.targetPackages.stdenv.cc.targetPrefix}cc";
    cxxForBuild = "${pkgsBuildBuild.targetPackages.stdenv.cc}/bin/${pkgsBuildBuild.targetPackages.stdenv.cc.targetPrefix}c++";
    ccForHost  = "${pkgsBuildHost.targetPackages.stdenv.cc}/bin/${pkgsBuildHost.targetPackages.stdenv.cc.targetPrefix}cc";
    cxxForHost = "${pkgsBuildHost.targetPackages.stdenv.cc}/bin/${pkgsBuildHost.targetPackages.stdenv.cc.targetPrefix}c++";
    ccForTarget  = "${pkgsBuildTarget.targetPackages.stdenv.cc}/bin/${pkgsBuildTarget.targetPackages.stdenv.cc.targetPrefix}cc";
    cxxForTarget = "${pkgsBuildTarget.targetPackages.stdenv.cc}/bin/${pkgsBuildTarget.targetPackages.stdenv.cc.targetPrefix}c++";
    lldForTarget = "${pkgsBuildTarget.targetPackages.stdenv.cc}/bin/${pkgsBuildTarget.targetPackages.stdenv.cc.targetPrefix}ld.lld";
  in [
    "--release-channel=stable"
    "--set=build.rustc=${rustc}/bin/rustc"
    "--set=build.cargo=${cargo}/bin/cargo"
    "--enable-rpath"
    "--enable-vendor"
    "--build=${rust.toRustTargetSpec stdenv.buildPlatform}"
    "--host=${rust.toRustTargetSpec stdenv.hostPlatform}"
    # std is built for all platforms in --target.
    "--target=${concatStringsSep "," ([
      (rust.toRustTargetSpec stdenv.targetPlatform)

    # (build!=target): When cross-building a compiler we need to add
    # the build platform as well so rustc can compile build.rs
    # scripts.
    ] ++ optionals (stdenv.buildPlatform != stdenv.targetPlatform) [
      (rust.toRustTargetSpec stdenv.buildPlatform)

    # (host!=target): When building a cross-targeting compiler we
    # need to add the host platform as well so rustc can compile
    # build.rs scripts.
    ] ++ optionals (stdenv.hostPlatform != stdenv.targetPlatform) [
      (rust.toRustTargetSpec stdenv.hostPlatform)
    ])}"

    "${setBuild}.cc=${ccForBuild}"
    "${setHost}.cc=${ccForHost}"
    "${setTarget}.cc=${ccForTarget}"

    "${setBuild}.linker=${ccForBuild}"
    "${setHost}.linker=${ccForHost}"
     ${setTarget}.linker=${ccForTarget}")

    "${setBuild}.cxx=${cxxForBuild}"
    "${setHost}.cxx=${cxxForHost}"
    "${setTarget}.cxx=${cxxForTarget}"

...
```

So the linkers for:

build=x86_64-unknown-gnu-linux
host=x86_64-unknown-gnu-linux
target=x86_64-unknown--uefi

will be, e.g. build=gcc cc-wrapped, host=llvm cc-wrapped, target=llvm's cc-wrapped, which all uses `ld` under the hood, which won't work for my purposes here.

I am not knowledgeable enough again about cc-wrappers to understand how I can swap the linker backend under the hood of the cc-wrapper and pass it back, otherwise, I will have to hack platform-specifics inside the rustc.nix derivation to build a modified linker with ld.lld, it seems undesirable because the domain knowledge should not really end there I believe.

The easiest seems again to get a ld-wrapper that knows about -flavor, I just build the right CC from the get-go with a ld.lld linker rather than binutils's ld, and… this should work, I imagine now.

I spent more almost 10 hours non-stop on that issue, reading the source code of Rust, asking Rust developers and so on and so forth, I just don't know what to do anymore. :)
