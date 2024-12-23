From: "AngryLoki" <AngryLoki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Mon, 23 Dec 2024 04:05:28 +0000
Message-ID: <197885.c2558866363@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2558866363
X-GitHub-Login: AngryLoki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You are using `-DCMAKE_CXX_COMPILER=hipcc` when building `composable_kernel`
> 
> ```
> $ nix log .#rocmPackages.composable_kernel_build | grep CMAKE_CXX_COMPILER                                            
> CMAKE_CXX_COMPILER: /nix/store/45aqs6snwhnnhsvpbjrbrf4hfsk2pdix-clr-6.3.1/bin/clang++
> ```

Maybe it is overriden, I checked in https://hydra.nixos.org/build/253114834/log - `-DCMAKE_CXX_COMPILER=clang++ ... -DCMAKE_CXX_COMPILER=hipcc` set in https://github.com/NixOS/nixpkgs/blob/7ba25148dc89037ded10338d126e233758679156/pkgs/development/rocm-modules/6/composable_kernel/default.nix#L55
