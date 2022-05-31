From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.8.0 -> 2.9.0
Date: Tue, 31 May 2022 00:07:11 +0000
Message-ID: <175541.c1141548996@nixpkgs.nixlore.dev>
In-Reply-To: <175541@nixpkgs.nixlore.dev>
References: <175541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175541#issuecomment-1141548996
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 175541` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- nixui

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  4 packages failed to build:

- colmena
- nix-doc
- nix-eval-jobs
- nix-plugins

  59 packages built:

- appvm
- bundix
- cabal2nix
- cached-nix-shell
- comma
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- dydisnix
- fusionInventory
- go2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.nix-paths
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- libnixxml
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- nix (nixVersions.nix_2_9 ,nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
- nix-index
- nix-pin
- nix-prefetch
- nix-prefetch-bzr
- nix-prefetch-cvs
- nix-prefetch-docker
- nix-prefetch-git
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-serve
- nix-simple-deploy
- nix-template
- nix-update
- nix-update-source
- nixStatic
- nixos-generators
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- node2nix
- npins
- nuget-to-nix
- nvfetcher
- prefetch-yarn-deps
- python310Packages.nix-kernel
- python39Packages.nix-kernel
- rnix-lsp
- terranix
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- update-nix-fetchgit
- vgo2nix
- vulnix
- wp4nix
- yarn2nix
```
error: builder for '/nix/store/dlc0mk3knwaa432aqrr34zr73yshv4la-nix-plugins-9.0.0.drv' failed with exit code 2;
       last 10 log lines:
       >                  from /nix/store/rslfmai8503xhyz8b5hb2qdxv2vgjfnb-nix-2.9.0-dev/include/nix/primops.hh:3,
       >                  from /build/source/extra-builtins.cc:2:
       > /nix/store/rslfmai8503xhyz8b5hb2qdxv2vgjfnb-nix-2.9.0-dev/include/nix/eval-inline.hh: In instantiation of 'void nix::EvalState::forceValue(nix::Value&, Callable) [with Callable = nix::Pos]':
       > /build/source/extra-builtins.cc:56:25:   required from here
       > /nix/store/rslfmai8503xhyz8b5hb2qdxv2vgjfnb-nix-2.9.0-dev/include/nix/eval-inline.hh:106:30: error: no match for call to '(nix::Pos) ()'
       >   106 |         throwEvalError(getPos(), "infinite recursion encountered");
       >       |                        ~~~~~~^~
       > make[2]: *** [CMakeFiles/nix-extra-builtins.dir/build.make:76: CMakeFiles/nix-extra-builtins.dir/extra-builtins.cc.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/nix-extra-builtins.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/dlc0mk3knwaa432aqrr34zr73yshv4la-nix-plugins-9.0.0.drv'.
error: builder for '/nix/store/rl8sc0r4gfxhfkm84ghccw53kp92ridi-nix-eval-jobs-0.0.6.drv' failed with exit code 1;
       last 10 log lines:
       > In file included from /nix/store/rslfmai8503xhyz8b5hb2qdxv2vgjfnb-nix-2.9.0-dev/include/nix/eval.hh:3,
       >                  from ../src/nix-eval-jobs.cc:8:
       > /nix/store/rslfmai8503xhyz8b5hb2qdxv2vgjfnb-nix-2.9.0-dev/include/nix/attr-set.hh:98:31: note: candidate: 'std::vector<const nix::Attr*> nix::Bindings::lexicographicOrder(const nix::SymbolTable&) const'
       >    98 |     std::vector<const Attr *> lexicographicOrder(const SymbolTable & symbols) const
       >       |                               ^~~~~~~~~~~~~~~~~~
       > /nix/store/rslfmai8503xhyz8b5hb2qdxv2vgjfnb-nix-2.9.0-dev/include/nix/attr-set.hh:98:31: note:   candidate expects 1 argument, 0 provided
       > ../src/nix-eval-jobs.cc:297:66: error: no match for 'operator*' (operand type is 'nix::PosIdx')
       >   297 |                         recurse = state.forceBool(*attrv->value, *attrv->pos);
       >       |                                                                  ^~~~~~~~~~~
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/rl8sc0r4gfxhfkm84ghccw53kp92ridi-nix-eval-jobs-0.0.6.drv'.
error: 1 dependencies of derivation '/nix/store/s8s7lkfw3b7km23p46v82l92zn79ssgp-colmena-0.3.0.drv' failed to build
error: builder for '/nix/store/rjmb5cb1gdsvmsp00jkxirg9ybixpa87-nix-doc-0.5.3.drv' failed with exit code 101;
       last 10 log lines:
       >   exit status: 1
       >
       >   --- stderr
       >
       >
       >   error occurred: Command "/nix/store/r7r10qvsqlnvbzjkjinvscjlahqbxifl-gcc-wrapper-11.3.0/bin/c++" "-O2" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-shared" "-Wall" "-Wextra" "-std=c++17" "-isystem" "/nix/store/rslfmai8503xhyz8b5hb2qdxv2vgjfnb-nix-2.9.0-dev/include/nix" "-isystem" "/nix/store/xfia8xaq94slxmh5phqddqd8s1vcm7kg-boehm-gc-8.0.6-dev/include" "-L\"/nix/store/59galnfxqfih6146d1x32f3wdfv5cvxr-nix-2.9.0/lib\"" "-L\"/nix/store/xjiixs863ck3lkv1k1izw9rlipx6jscl-boehm-gc-8.0.6/lib\"" "-lnixexpr" "-lnixstore" "-lnixutil" "-lgc" "-lpthread" "-ldl" "-isystem" "/nix/store/rslfmai8503xhyz8b5hb2qdxv2vgjfnb-nix-2.9.0-dev/include/nix" "-L\"/nix/store/59galnfxqfih6146d1x32f3wdfv5cvxr-nix-2.9.0/lib\"" "-lnixstore" "-lnixutil" "-isystem" "/nix/store/rslfmai8503xhyz8b5hb2qdxv2vgjfnb-nix-2.9.0-dev/include/nix" "-L\"/nix/store/59galnfxqfih6146d1x32f3wdfv5cvxr-nix-2.9.0/lib\"" "-lnixmain" "-DNIX_2_4_0" "-DNIX_2_6_0" "-o" "/build/source/target/x86_64-unknown-linux-gnu/release/build/nix-doc-plugin-a2f7562d43b72495/out/plugin.o" "-c" "plugin.cpp" with args "c++" did not execute successfully (status code exit status: 1).
       >
       >
       > warning: build failed, waiting for other jobs to finish...
       > error: build failed
       For full logs, run 'nix log /nix/store/rjmb5cb1gdsvmsp00jkxirg9ybixpa87-nix-doc-0.5.3.drv'.
```
@adisbladis @Mic92 @lf- @shlevy @zhaofengli
