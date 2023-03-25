From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_latest: 14 -> 15
Date: Sat, 25 Mar 2023 12:21:07 +0000
Message-ID: <213202.c1483810422@nixpkgs.nixlore.dev>
In-Reply-To: <213202@nixpkgs.nixlore.dev>
References: <213202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213202#issuecomment-1483810422
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Latest run: https://hydra.nixos.org/eval/1792520?compare=1792488#tabs-now-fail
> 
> It looks like all of the remaining (38) failures can be traced back to:
> 
> * [`swiftPackages.XCTest` on `aarch64-darwin`](https://hydra.nixos.org/build/213746341) (seems to have timed out but there's no log output..)
>   
>   * edit: when building locally this (or swift anyways) does fail to build
> * [`swiftPackages.swift-unwrapped` on `x86_64-darwin`](https://hydra.nixos.org/build/213756623): log [here](https://hydra.nixos.org/build/213798518/nixlog/1), missing intrinsics for `__builtin_elementwise_add_sat`/`__builtin_elementwise_sub_sat`

Is there an upstream issue on those missing intrinsics? We can keep LLVM14 for them I guess.
