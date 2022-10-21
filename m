From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive-unstable: 2020-02-15 -> 2022-05-19
Date: Fri, 21 Oct 2022 20:14:34 +0000
Message-ID: <196828.c1287393620@nixpkgs.nixlore.dev>
In-Reply-To: <196828@nixpkgs.nixlore.dev>
References: <196828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196828#issuecomment-1287393620
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build libfive

Fails for me on macos 10.15:
```
FAILED: libfive/src/CMakeFiles/libfive.dir/eval/eval_jacobian.cpp.o 
/nix/store/w20by2g6j2zkckixf1mmj60n3dqm7hc3-clang-wrapper-11.1.0/bin/clang++ -Dlibfive_EXPORTS -I/tmp/nix-build-libfive-unstable-2022-05-19.drv-0/source/libfive/src/../include -isystem /nix/store/2c70basc65vx9c29j1fk49bzgg11frin-eigen-3.4.0/include/eigen3 -Wall -Wextra -g -fPIC -pedantic -Werror=switch -march=native -O3 -DNDEBUG 
In file included from /tmp/nix-build-libfive-unstable-2022-05-19.drv-0/source/libfive/src/eval/eval_jacobian.cpp:10:
In file included from /tmp/nix-build-libfive-unstable-2022-05-19.drv-0/source/libfive/src/../include/libfive/eval/eval_jacobian.hpp:13:
In file included from /tmp/nix-build-libfive-unstable-2022-05-19.drv-0/source/libfive/src/../include/libfive/eval/eval_feature.hpp:13:
In file included from /tmp/nix-build-libfive-unstable-2022-05-19.drv-0/source/libfive/src/../include/libfive/eval/eval_deriv_array.hpp:13:
/tmp/nix-build-libfive-unstable-2022-05-19.drv-0/source/libfive/src/../include/libfive/eval/eval_array.hpp:127:5: error: use of undeclared identifier 'aligned_alloc'
    ALIGNED_OPERATOR_NEW_AND_DELETE(ArrayEvaluator)
    ^
/tmp/nix-build-libfive-unstable-2022-05-19.drv-0/source/libfive/src/../include/libfive/render/brep/default_new_delete.hpp:61:16: note: expanded from macro 'ALIGNED_OPERATOR_NEW_AND_DELETE'
        return aligned_alloc(std::alignment_of_v<T>, size);
```
