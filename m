From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Mon, 02 Oct 2023 23:46:20 +0000
Message-ID: <235226.c1743928904@nixpkgs.nixlore.dev>
In-Reply-To: <235226@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#issuecomment-1743928904
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium, @SomeoneSerge - are you able to run the GPU version successfully with CLI and/or Python? I started a branch on your work to add the R package, and everything is working except for the GPU. My branch is [here](https://github.com/nviets/nixpkgs/blob/catboost122R/pkgs/development/libraries/catboost/default.nix), and I am waiting for this one to merge before opening the draft PR. Mine fails on:

```
➜ ./result/bin/Rscript test.R
Loading required package: ggplot2
Loading required package: lattice
Error in catboost.train(pool_train, pool_test, params) :
  /build/source/catboost/cuda/cuda_lib/cuda_base.h:281: CUDA error 35: CUDA driver version is insufficient for CUDA runtime version
Execution halted
```

I guess my two questions are 1) am I handling the R library build correctly because I'm not sure if its supposed to reference the /build/* directory like that and 2) why is it failing on this CUDA message? I tried several versions of CUDA, which makes me think I'm missing a header file or something.

Your work looks good to go, so I don't want this question to hold up your merge. We can check it out on my follow up PR later. Thanks!
