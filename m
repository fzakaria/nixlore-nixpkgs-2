From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: include files from gen-device
Date: Thu, 06 Aug 2020 16:16:01 +0000
Message-ID: <94794.c670028208@nixpkgs.nixlore.dev>
In-Reply-To: <94794@nixpkgs.nixlore.dev>
References: <94794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94794#issuecomment-670028208
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, building a binary for an nrf-based board is still failing:
```
$ tinygo build -target=microbit -o test
error: failed to build /nix/store/dlas998iig5xgmllr25kl5y97kfa35p5-tinygo-0.13.1/share/tinygo/lib/compiler-rt/lib/builtins/absvdi2.c: none of these commands were found in your $PATH: clang-10
```

Tinygo tries to find find clang under the name `clang-10`. If I patch this to also try just `clang` it fails with:
```
$ tinygo build -target=microbit -o test
clang-10: error: argument unused during compilation: '-nostdlibinc' [-Werror,-Wunused-command-line-argument]
clang-10: error: argument unused during compilation: '--gcc-toolchain=/nix/store/b3zsk4ihlpiimv3vff86bb5bxghgdzb9-gcc-9.2.0' [-Werror,-Wunused-command-line-argument]
error: failed to build /nix/store/vd8hhfnr22kmv0b8szlbpd4yj4sj3q9g-tinygo-0.13.1/share/tinygo/lib/compiler-rt/lib/builtins/absvdi2.c: exit status 1```
