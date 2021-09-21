From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various crystal improvements
Date: Tue, 21 Sep 2021 13:46:43 +0000
Message-ID: <131808.c924006188@nixpkgs.nixlore.dev>
In-Reply-To: <131808@nixpkgs.nixlore.dev>
References: <131808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131808#issuecomment-924006188
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran nixpkgs-review on this per request from @siraben on matrix and saw 11 failures as well.

Logs:
`$ nixpkgs-review pr 131808`
```console
$ nixpkgs-review pr 131808
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/131808/head:refs/nixpkgs-review/1
remote: Enumerating objects: 8903, done.
remote: Counting objects: 100% (4017/4017), done.
remote: Compressing objects: 100% (40/40), done.
remote: Total 8903 (delta 3984), reused 3998 (delta 3977), pack-reused 4886
Receiving objects: 100% (8903/8903), 7.89 MiB | 1.91 MiB/s, done.
Resolving deltas: 100% (6267/6267), completed with 1129 local objects.
From https://github.com/NixOS/nixpkgs
   78230d1c42c..16483464441  master                -> refs/nixpkgs-review/0
   b7387c5cf46..3c041ff9302  refs/pull/131808/head -> refs/nixpkgs-review/1
$ git worktree add /Users/abathur/.cache/nixpkgs-review/pr-131808/nixpkgs 16483464441212d6b0c213c01dc06747d38831ea
Preparing worktree (detached HEAD 16483464441)
Updating files: 100% (27917/27917), done.
HEAD is now at 16483464441 Merge pull request #136022 from hercules-ci/fetcher-testing
$ git merge --no-commit --no-ff 3c041ff9302b9350affe09a1ad87e6352b40d41b
Auto-merging pkgs/top-level/all-packages.nix
Auto-merging pkgs/applications/version-management/git-and-tools/thicket/default.nix
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/abathur/.cache/nixpkgs-review/pr-131808/build.nix
error: builder for '/nix/store/dhr9b6rpnbl6lwz6q9nr02mmzgp9q4f3-crystal-0.36.1.drv' failed with exit code 2;
       last 10 log lines:
       > build flags: -j4 -l4 SHELL=/nix/store/j4bf4z7zrd461r4bjiwsrnzc5am0jv9a-bash-4.4-p23/bin/bash CRYSTAL_CONFIG_VERSION=0.36.1 all docs
       > Using /nix/store/m3r89fg3h2w21x0zspg9kz89vl9wirq8-llvm-10.0.1-dev/bin/llvm-config [version=10.0.1]
       > clang++ -c  -o src/llvm/ext/llvm_ext.o src/llvm/ext/llvm_ext.cc -I/nix/store/m3r89fg3h2w21x0zspg9kz89vl9wirq8-llvm-10.0.1-dev/include -std=c++14 -stdlib=libc++  -fno-exceptions -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS
       > clang -fPIC    -c -o src/ext/sigfault.o src/ext/sigfault.c
       > ar -rcs src/ext/libcrystal.a src/ext/sigfault.o
       > CRYSTAL_CONFIG_LIBRARY_PATH="" CRYSTAL_CONFIG_BUILD_COMMIT="" SOURCE_DATE_EPOCH="1632229840" ./bin/crystal build --release --single-module --threads 4  -o .build/crystal src/compiler/crystal.cr -D without_openssl -D without_zlib
       > ./bin/crystal: line 156: crystal: command not found
       > ./bin/crystal: /nix/store/ajd56xc2z5ri9gsxp8zmd5ga14nj7rah-crystal-binary-0.36.1/bin/crystal: /usr/bin/env: bad interpreter: Operation not permitted
       > ./bin/crystal: line 167: /nix/store/ajd56xc2z5ri9gsxp8zmd5ga14nj7rah-crystal-binary-0.36.1/bin/crystal: Undefined error: 0
       > make: *** [Makefile:122: .build/crystal] Error 1
       For full logs, run 'nix log /nix/store/dhr9b6rpnbl6lwz6q9nr02mmzgp9q4f3-crystal-0.36.1.drv'.
error: 1 dependencies of derivation '/nix/store/nsjvx003d0qh696b8jsap3kvpl2rwxix-crystal-1.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b4izsp2a0c5z928bqaplb4aqrr08raqx-lucky-cli-0.26.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0n9vx94jwi9j0nd8xr3sbgbzfaxa3lvw-shards-0.15.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/z2h74lzn1b2y54igpsrcphldvw49vsip-ameba-0.14.3.drv' failed to build
error: 2 dependencies of derivation '/nix/store/519ibzhhc6x32ccc2pvfrghsgan6sk39-crystal2nix-0.1.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/0w05nl5qsi28yrdr7n3xifr6ncd8nqzn-icr-unstable-2021-03-14.drv' failed to build
error: 2 dependencies of derivation '/nix/store/7lc1wm3aln7c7dgb0fs1xkrz6i1vbf6i-mint-0.14.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/cnbdqjpffhngpxfy9j8l5bja5lic40jg-oq-1.3.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/m3rz1kfigkm4y9qfrk86yasf58ad9yc4-scry-0.9.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/grrmlfsixgynwrcmpq56y6mi2s2fnxv2-thicket-0.1.5.drv' failed to build
error: 11 dependencies of derivation '/nix/store/i2ymx76pa80hb9649iv8h3f4mahlj0mb-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/131808

11 packages failed to build:
ameba crystal crystal2nix crystal_0_36 icr lucky-cli mint oq scry shards thicket

error: build log of '/nix/store/z2h74lzn1b2y54igpsrcphldvw49vsip-ameba-0.14.3.drv' is not available
error: build log of '/nix/store/9zw09wgngl1s8fn722w946ly2707pra9-ameba-0.14.3' is not available
error: build log of '/nix/store/nsjvx003d0qh696b8jsap3kvpl2rwxix-crystal-1.0.0.drv' is not available
error: build log of '/nix/store/l4bxmlbgisrgc10c5hjh3cgh58jzg29m-crystal-1.0.0' is not available
error: build log of '/nix/store/519ibzhhc6x32ccc2pvfrghsgan6sk39-crystal2nix-0.1.1.drv' is not available
error: build log of '/nix/store/n09mavaz12fv2cp4gsz13bvczs8bmdxw-crystal2nix-0.1.1' is not available
$ nix-shell /Users/abathur/.cache/nixpkgs-review/pr-131808/shell.nix
```
`$ nix log /nix/store/dhr9b6rpnbl6lwz6q9nr02mmzgp9q4f3-crystal-0.36.1.drv`
```console
$ nix log /nix/store/dhr9b6rpnbl6lwz6q9nr02mmzgp9q4f3-crystal-0.36.1.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/kidhrskg9w0scx0jy7kqv20z01l5sgzl-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
substituteStream(): WARNING: pattern '{% if flag?(:gnu) %}"listen: "{% else %}"bind: "{% end %}' doesn't match anything in file 'spec/std/socket/tcp_server_spec.cr'
substituteStream(): WARNING: pattern '01 Jan 2020' doesn't match anything in file 'spec/std/http/cookie_spec.cr'
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j4 -l4 SHELL=/nix/store/j4bf4z7zrd461r4bjiwsrnzc5am0jv9a-bash-4.4-p23/bin/bash CRYSTAL_CONFIG_VERSION=0.36.1 all docs
Using /nix/store/m3r89fg3h2w21x0zspg9kz89vl9wirq8-llvm-10.0.1-dev/bin/llvm-config [version=10.0.1]
clang++ -c  -o src/llvm/ext/llvm_ext.o src/llvm/ext/llvm_ext.cc -I/nix/store/m3r89fg3h2w21x0zspg9kz89vl9wirq8-llvm-10.0.1-dev/include -std=c++14 -stdlib=libc++  -fno-exceptions -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS
clang -fPIC    -c -o src/ext/sigfault.o src/ext/sigfault.c
ar -rcs src/ext/libcrystal.a src/ext/sigfault.o
CRYSTAL_CONFIG_LIBRARY_PATH="" CRYSTAL_CONFIG_BUILD_COMMIT="" SOURCE_DATE_EPOCH="1632229840" ./bin/crystal build --release --single-module --threads 4  -o .build/crystal src/compiler/crystal.cr -D without_openssl -D without_zlib
./bin/crystal: line 156: crystal: command not found
./bin/crystal: /nix/store/ajd56xc2z5ri9gsxp8zmd5ga14nj7rah-crystal-binary-0.36.1/bin/crystal: /usr/bin/env: bad interpreter: Operation not permitted
./bin/crystal: line 167: /nix/store/ajd56xc2z5ri9gsxp8zmd5ga14nj7rah-crystal-binary-0.36.1/bin/crystal: Undefined error: 0
make: *** [Makefile:122: .build/crystal] Error 1
```
