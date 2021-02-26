From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 26 Feb 2021 04:38:35 +0000
Message-ID: <105026.c786405792@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-786405792
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> in job ‘hugo’:
> error: --- TypeError --- hydra-eval-jobs
> at: (18:1) in file: /nix/store/402rx1ifnn81mji34r8y93mq5gjjm2vi-source/pkgs/build-support/fetchpatch/default.nix
> 
>     17| in
>     18| fetchurl ({
>       | ^
>     19|   postFetch = ''
> 
> anonymous function at /nix/store/402rx1ifnn81mji34r8y93mq5gjjm2vi-source/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'meta'
> ```
>
>
> I'm not sure how to decipher this, since locally I can build both right from this PR.

This seemed to be a path through the linux stdenv (go -> cc -> ... -> bzip2 -> autoreconfHook -> libtool2). The `autoreconfHook` reference was added in 01ce36f7883cd8fbbeeb3d023222ef031228f6bd (as part of https://github.com/NixOS/nixpkgs/pull/66528), IIUC this makes `libtool2` part of the fetchurl bootstrap. I've added the warning in a commit here.

Full error
```
$ nix-instantiate pkgs/top-level/release.nix --argstr officialRelease false --arg supportedSystems '[ "aarch64-darwin" ]' --arg limitedSupportedSystems '[]' -A hugo.aarch64-darwin --show-trace

error: while evaluating 'g' at /Users/lorne/src/nixpkgs/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /Users/lorne/src/nixpkgs/pkgs/top-level/release-lib.nix:146:38, called from undefined position:
while evaluating the attribute 'meta.hydraPlatforms' at /Users/lorne/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:373:19:
while evaluating the attribute 'meta.platforms' at /Users/lorne/src/nixpkgs/pkgs/development/go-modules/generic/default.nix:238:7:
while evaluating the attribute 'go_1_16' at /Users/lorne/src/nixpkgs/pkgs/top-level/all-packages.nix:10257:3:
while evaluating 'callPackageWith' at /Users/lorne/src/nixpkgs/lib/customisation.nix:117:35, called from /Users/lorne/src/nixpkgs/pkgs/top-level/all-packages.nix:10257:13:
while evaluating 'makeOverridable' at /Users/lorne/src/nixpkgs/lib/customisation.nix:67:24, called from /Users/lorne/src/nixpkgs/lib/customisation.nix:121:8:
while evaluating 'optionalAttrs' at /Users/lorne/src/nixpkgs/lib/attrsets.nix:349:25, called from /Users/lorne/src/nixpkgs/pkgs/top-level/all-packages.nix:10259:8:
while evaluating the attribute 'cc.isGNU' at /Users/lorne/src/nixpkgs/pkgs/stdenv/generic/default.nix:168:14:
while evaluating the attribute 'gcc' at /Users/lorne/src/nixpkgs/pkgs/stdenv/linux/default.nix:307:7:
while evaluating 'makeOverridable' at /Users/lorne/src/nixpkgs/lib/customisation.nix:67:24, called from /Users/lorne/src/nixpkgs/pkgs/stdenv/linux/default.nix:307:13:
while evaluating anonymous function at /Users/lorne/src/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:8:1, called from /Users/lorne/src/nixpkgs/lib/customisation.nix:69:16:
while evaluating the attribute 'gcc-unwrapped' at /Users/lorne/src/nixpkgs/pkgs/stdenv/linux/default.nix:275:7:
while evaluating the attribute 'gcc-unwrapped.override' at /Users/lorne/src/nixpkgs/pkgs/top-level/all-packages.nix:9805:3:
while evaluating 'addMetaAttrs' at /Users/lorne/src/nixpkgs/lib/meta.nix:15:28, called from /Users/lorne/src/nixpkgs/pkgs/top-level/all-packages.nix:9993:11:
while evaluating 'wrapCC' at /Users/lorne/src/nixpkgs/pkgs/top-level/all-packages.nix:11130:12, called from /Users/lorne/src/nixpkgs/pkgs/top-level/all-packages.nix:9993:20:
while evaluating 'wrapCCWith' at /Users/lorne/src/nixpkgs/pkgs/top-level/all-packages.nix:11104:5, called from /Users/lorne/src/nixpkgs/pkgs/top-level/all-packages.nix:11130:16:
while evaluating 'callPackageWith' at /Users/lorne/src/nixpkgs/lib/customisation.nix:117:35, called from /Users/lorne/src/nixpkgs/pkgs/top-level/all-packages.nix:11118:7:
while evaluating 'makeOverridable' at /Users/lorne/src/nixpkgs/lib/customisation.nix:67:24, called from /Users/lorne/src/nixpkgs/lib/customisation.nix:121:8:
while evaluating anonymous function at /Users/lorne/src/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:8:1, called from /Users/lorne/src/nixpkgs/lib/customisation.nix:69:16:
while evaluating the attribute 'cc.nativeTools' at /Users/lorne/src/nixpkgs/pkgs/stdenv/generic/default.nix:168:14:
while evaluating 'makeOverridable' at /Users/lorne/src/nixpkgs/lib/customisation.nix:67:24, called from /Users/lorne/src/nixpkgs/pkgs/stdenv/linux/default.nix:99:19:
while evaluating anonymous function at /Users/lorne/src/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:8:1, called from /Users/lorne/src/nixpkgs/lib/customisation.nix:69:16:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'glibc-2.32-37' at /Users/lorne/src/nixpkgs/pkgs/development/libraries/glibc/common.nix:195:3:
while evaluating the attribute 'CPPFLAGS' of the derivation 'python3-minimal-3.8.8' at /Users/lorne/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating anonymous function at /Users/lorne/src/nixpkgs/pkgs/development/interpreters/python/cpython/default.nix:237:41, called from undefined position:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'bzip2-1.0.6.0.2' at /Users/lorne/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'buildCommand' of the derivation 'hook' at /Users/lorne/src/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating 'optionalString' at /Users/lorne/src/nixpkgs/lib/strings.nix:202:5, called from /Users/lorne/src/nixpkgs/pkgs/build-support/trivial-builders.nix:382:12:
while evaluating the attribute 'patches' of the derivation 'libtool-2.4.6' at /Users/lorne/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating anonymous function at /Users/lorne/src/nixpkgs/pkgs/build-support/fetchpatch/default.nix:12:1, called from /Users/lorne/src/nixpkgs/pkgs/development/tools/misc/libtool/libtool2.nix:24:6:
anonymous function at /Users/lorne/src/nixpkgs/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'postFetch', at /Users/lorne/src/nixpkgs/pkgs/build-support/fetchpatch/default.nix:18:1
```
