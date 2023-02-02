From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make gprbuild build on Darwin
Date: Thu, 02 Feb 2023 23:14:58 +0000
Message-ID: <211526.c1414499095@nixpkgs.nixlore.dev>
In-Reply-To: <211526@nixpkgs.nixlore.dev>
References: <211526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211526#issuecomment-1414499095
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the new error message? And building what?

The same thing before the patch: `gnatcoll-core` that require `gprbuild`.

Full error log with the proposed patch gprbuild:

nix build .#gnatcoll-core 2>&1 | pbcopy
```
this derivation will be built:
  /nix/store/7mny5501s80yznrk238lcvzzswaivwjm-gnatcoll-core-23.0.0.drv
building '/nix/store/7mny5501s80yznrk238lcvzzswaivwjm-gnatcoll-core-23.0.0.drv'...
error: builder for '/nix/store/7mny5501s80yznrk238lcvzzswaivwjm-gnatcoll-core-23.0.0.drv' failed with exit code 2;
       last 10 log lines:
       > source root is source
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > build flags: SHELL=/nix/store/1r1zhjpzpwr0m8w3di7n8phympxw2d3d-bash-5.2-p15/bin/bash prefix=/nix/store/cc55mib9l5mdp8zscbarxq4sqlsfykb7-gnatcoll-core-23.0.0 PROCESSORS=\$\(NIX_BUILD_CORES\) TARGET=x86_64-apple-darwin
       > dyld[98900]: Library not loaded: @rpath/libgpr.dylib
       >   Referenced from: <no uuid> /nix/store/0f0bv3bz99zc1hrb638bacvvhsjp2fw8-gprbuild-23.0.0/bin/gprconfig
       >   Reason: tried: '/nix/store//gpr/lib/production/relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_schema.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_dom.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_sax.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_input.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_unicode.relocatable/libgpr.dylib' (no such file), '/nix/store//obj/production/libgpr.dylib' (no such file), '/nix/store/4fs2skzm9pkjrsrpykxlidvl8mf82i12-gnat-12.2.0/lib/gcc/x86_64-apple-darwin/12.2.0/adainclude/libgpr.dylib' (no such file), '/nix/store/4fs2skzm9pkjrsrpykxlidvl8mf82i12-gnat-12.2.0/lib/gcc/x86_64-apple-darwin/12.2.0/adalib/libgpr.dylib' (no such file), '/nix/store/4fs2skzm9pkjrsrpykxlidvl8mf82i12-gnat-12.2.0/lib/libgpr.dylib' (no such file), '/nix/store/1ah9yw235zi4mq8c3zqip4jrvzpdnz0y-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libgpr.dylib' (no such file), '/nix/store//gpr/lib/production/relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_schema.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_dom.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_sax.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_input.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_unicode.relocatable/libgpr.dylib' (no such file), '/nix/store//obj/production/libgpr.dylib' (no such file), '/nix/store/4fs2skzm9pkjrsrpykxlidvl8mf82i12-gnat-12.2.0/lib/gcc/x86_64-apple-darwin/12.2.0/adainclude/libgpr.dylib' (no such file), '/nix/store/4fs2skzm9pkjrsrpykxlidvl8mf82i12-gnat-12.2.0/lib/gcc/x86_64-apple-darwin/12.2.0/adalib/libgpr.dylib' (no such file), '/nix/store/4fs2skzm9pkjrsrpykxlidvl8mf82i12-gnat-12.2.0/lib/libgpr.dylib' (no such file), '/nix/store/1ah9yw235zi4mq8c3zqip4jrvzpdnz0y-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libgpr.dylib' (no such file), '/usr/local/lib/libgpr.dylib' (no such file), '/usr/lib/libgpr.dylib' (no such file, not in dyld cache)
       > Makefile:71: *** No toolchain found for target "x86_64-apple-darwin".  Stop.
       For full logs, run 'nix log /nix/store/7mny5501s80yznrk238lcvzzswaivwjm-gnatcoll-core-23.0.0.drv'.
```
it build fine but at runtime we get the same error that without your path.

and without

nix build .#gnatcoll-core 2>&1 | pbcopy
```
this derivation will be built:
  /nix/store/81xbiwkahcyanzm7ma2cd233aqf7zx33-gnatcoll-core-23.0.0.drv
building '/nix/store/81xbiwkahcyanzm7ma2cd233aqf7zx33-gnatcoll-core-23.0.0.drv'...
error: builder for '/nix/store/81xbiwkahcyanzm7ma2cd233aqf7zx33-gnatcoll-core-23.0.0.drv' failed with exit code 2;
       last 10 log lines:
       > source root is source
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > build flags: SHELL=/nix/store/1r1zhjpzpwr0m8w3di7n8phympxw2d3d-bash-5.2-p15/bin/bash prefix=/nix/store/17nrswbk8l8r0y77y5vi6rwba1c0njd3-gnatcoll-core-23.0.0 PROCESSORS=\$\(NIX_BUILD_CORES\) TARGET=x86_64-apple-darwin
       > dyld[96270]: Library not loaded: @rpath/libgpr.dylib
       >   Referenced from: <no uuid> /nix/store/b3n6r92f3c2cn9gjmxw31plvq0zdszqc-gprbuild-23.0.0/bin/gprconfig
       >   Reason: tried: '/nix/store//gpr/lib/production/relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_schema.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_dom.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_sax.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_input.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_unicode.relocatable/libgpr.dylib' (no such file), '/nix/store//obj/production/libgpr.dylib' (no such file), '/nix/store/4fs2skzm9pkjrsrpykxlidvl8mf82i12-gnat-12.2.0/lib/gcc/x86_64-apple-darwin/12.2.0/adainclude/libgpr.dylib' (no such file), '/nix/store/4fs2skzm9pkjrsrpykxlidvl8mf82i12-gnat-12.2.0/lib/gcc/x86_64-apple-darwin/12.2.0/adalib/libgpr.dylib' (no such file), '/nix/store/4fs2skzm9pkjrsrpykxlidvl8mf82i12-gnat-12.2.0/lib/libgpr.dylib' (no such file), '/nix/store/1ah9yw235zi4mq8c3zqip4jrvzpdnz0y-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libgpr.dylib' (no such file), '/nix/store//gpr/lib/production/relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_schema.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_dom.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_sax.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_input.relocatable/libgpr.dylib' (no such file), '/nix/store/dnjk3lr022ndrjfawz72zycbnjhnvrfm-xmlada-23.0.0/lib/xmlada/xmlada_unicode.relocatable/libgpr.dylib' (no such file), '/nix/store//obj/production/libgpr.dylib' (no such file), '/nix/store/4fs2skzm9pkjrsrpykxlidvl8mf82i12-gnat-12.2.0/lib/gcc/x86_64-apple-darwin/12.2.0/adainclude/libgpr.dylib' (no such file), '/nix/store/4fs2skzm9pkjrsrpykxlidvl8mf82i12-gnat-12.2.0/lib/gcc/x86_64-apple-darwin/12.2.0/adalib/libgpr.dylib' (no such file), '/nix/store/4fs2skzm9pkjrsrpykxlidvl8mf82i12-gnat-12.2.0/lib/libgpr.dylib' (no such file), '/nix/store/1ah9yw235zi4mq8c3zqip4jrvzpdnz0y-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libgpr.dylib' (no such file), '/usr/local/lib/libgpr.dylib' (no such file), '/usr/lib/libgpr.dylib' (no such file, not in dyld cache)
       > Makefile:71: *** No toolchain found for target "x86_64-apple-darwin".  Stop.
       For full logs, run 'nix log /nix/store/81xbiwkahcyanzm7ma2cd233aqf7zx33-gnatcoll-core-23.0.0.drv'.
```
When I see the linked script I think it is too late because grr is already linked with wrong dylib and the hook doesn't fix MACH-O executable (I don't know a automated way to find this maybe a combination of find+file 🤷).

With `git grep fixDarwinDylibNames` I see some patterns with `stdenv.isDarwin` instead of `stdenv.hostPlatform.isDarwin`
```
pkgs/development/compilers/llvm/13/libcxx/default.nix:    ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
```
Which style is advised ? I think the explicit one is better for cross-compilation ?

@boeyms I launched `nix run nixpkgs#nixpkgs-review rev HEAD` without your first commit and it build fine. ~~Can you explain where the first commit is needed ? ~~Also can you review my [PR](https://github.com/boeyms/nixpkgs/pull/1) opened on your fork (I think it is ok if you fix all gnatcoll package at the same time). One patch is more upstreamable is to use @executable_file/../lib/libgpr.dylib (maybe guarded with a flag so we can enable the flag here) or maybe use prefix variable passed to make if you see a way to query it. This way we avoid keeping the patch forever and it will improve upstream.

EDIT: ok the first commit enable linking xmlada that isn't linked to gprbuild so you can continue in this PR to fix gnatcoll-python3. I think for xmlada using the hook mentioned might be better/more generic. I think I need the same for my PR (feel free to close/force push/ignore if you already fixed it on your side before). Have you a simple program that I can test ? (I haven't used gprbuild before)
