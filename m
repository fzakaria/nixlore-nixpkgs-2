From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: python3Packages.torch: migrate to setupCudaHook
Date: Wed, 02 Aug 2023 12:02:13 +0000
Message-ID: <245516.c1662083727@nixpkgs.nixlore.dev>
In-Reply-To: <245516@nixpkgs.nixlore.dev>
References: <245516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245516#issuecomment-1662083727
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
cmake_dependent_option(
    USE_CUDNN "Use cuDNN" ON
    "USE_CUDA" OFF)
```


This silently resets use_cuda to false. There's a bunch of other occasions where pytorch does that. The behaviour we'd like whenwe've set with_cuda but a dependency is missing is immediate failure
