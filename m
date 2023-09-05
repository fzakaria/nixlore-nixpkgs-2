From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Tue, 05 Sep 2023 15:40:23 +0000
Message-ID: <250435.c1706859871@nixpkgs.nixlore.dev>
In-Reply-To: <250435@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#issuecomment-1706859871
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim I'm seeing other failures on x86_64-linux:

```
make: *** [Makefile:146: all] Error 2
error: builder for '/nix/store/d6zxqkzjnib3ff5lkfpkm6p5nr3ws3gx-or-tools-9.4.drv' failed with exit code 2;
       last 10 log lines:
       >                  from /nix/store/ha21dh86hkl3065bgzfrg7zh6f45lmbf-gcc-12.3.0/include/c++/12.3.0/ext/alloc_traits.h:34,
       >                  from /nix/store/ha21dh86hkl3065bgzfrg7zh6f45lmbf-gcc-12.3.0/include/c++/12.3.0/unordered_map:41,
       >                  from /nix/store/ha21dh86hkl3065bgzfrg7zh6f45lmbf-gcc-12.3.0/include/c++/12.3.0/functional:61,
       >                  from /build/source/ortools/sat/zero_half_cuts.h:17:
       > /nix/store/ha21dh86hkl3065bgzfrg7zh6f45lmbf-gcc-12.3.0/include/c++/12.3.0/bits/stl_iterator_base_types.h:127:34: note: declared here
       >   127 |     struct _GLIBCXX17_DEPRECATED iterator
       >       |                                  ^~~~~~~~
       > [ 50%] Built target ortools_sat
       > [ 50%] Built target ortools_constraint_solver
       > make: *** [Makefile:146: all] Error 2
       For full logs, run 'nix log /nix/store/d6zxqkzjnib3ff5lkfpkm6p5nr3ws3gx-or-tools-9.4.drv'.
```

Couldn't find exactly to which derivation these are related to. Could you verify that?
