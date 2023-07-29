From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Make condition clearer
Date: Sat, 29 Jul 2023 21:54:49 +0000
Message-ID: <245807.c1656922115@nixpkgs.nixlore.dev>
In-Reply-To: <245807@nixpkgs.nixlore.dev>
References: <245807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245807#issuecomment-1656922115
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why but 9816ca55c2fd0619542f420f8e6cfaa8ebaf4ea8 `stdenv: Make condition clearer` somehow manages to break `aarch64-linux` bootstrap on `staging-next`:

```
$ nix build --no-link -f. --argstr system aarch64-linux patchelf
error: builder for '/nix/store/k9mdaj5a9rbpkc8x9hj9mw3papraamcn-patchelf-0.15.0.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/d963146m8sjym81rn2hkvf1mp4zbj25c-binutils-2.40/bin/ld: /nix/store/c7qmp1dgqf3hh4fjw74y2k662nmaslcy-xgcc-12.3.0/include/c++/12.3.0/ext/atomicity.h:66: undefined reference to `__aarch64_ldadd4_acq_rel'
       > /nix/store/d963146m8sjym81rn2hkvf1mp4zbj25c-binutils-2.40/bin/ld: /nix/store/c7qmp1dgqf3hh4fjw74y2k662nmaslcy-xgcc-12.3.0/include/c++/12.3.0/ext/atomicity.h:66: undefined reference to `__aarch64_ldadd4_acq_rel'
       > /nix/store/d963146m8sjym81rn2hkvf1mp4zbj25c-binutils-2.40/bin/ld: /nix/store/c7qmp1dgqf3hh4fjw74y2k662nmaslcy-xgcc-12.3.0/include/c++/12.3.0/ext/atomicity.h:66: undefined reference to `__aarch64_ldadd4_acq_rel'
       > /nix/store/d963146m8sjym81rn2hkvf1mp4zbj25c-binutils-2.40/bin/ld: patchelf.o: in function `__gnu_cxx::__atomic_add(int volatile*, int)':
       > /nix/store/c7qmp1dgqf3hh4fjw74y2k662nmaslcy-xgcc-12.3.0/include/c++/12.3.0/ext/atomicity.h:71: undefined reference to `__aarch64_ldadd4_acq_rel'
       > /nix/store/d963146m8sjym81rn2hkvf1mp4zbj25c-binutils-2.40/bin/ld: patchelf.o:/nix/store/c7qmp1dgqf3hh4fjw74y2k662nmaslcy-xgcc-12.3.0/include/c++/12.3.0/ext/atomicity.h:71: more undefined references to `__aarch64_ldadd4_acq_rel' follow
       > collect2: error: ld returned 1 exit status
       > make[1]: *** [Makefile:353: patchelf] Error 1
       > make[1]: Leaving directory '/build/patchelf-0.15.0/src'
       > make: *** [Makefile:442: all-recursive] Error 1
       For full logs, run 'nix log /nix/store/k9mdaj5a9rbpkc8x9hj9mw3papraamcn-patchelf-0.15.0.drv'.
error: 1 dependencies of derivation '/nix/store/b3zjy1973f1f4kjgaz491hciza00jzf4-bootstrap-stage4-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cq5z5gmv0mgidcna84axyqz84dfv398w-patchelf-0.15.0.drv' failed to build
```

The caveat is that it's a binfmt-misc system on qemu. MIght have bisected incorrectly.

@vcunat reported the same failure on real(yes?) `aarch64-linux` on current `staging-next`: https://hydra.nixos.org/build/229663092

Reverting the commit locally seems to repair `patchelf` build.
