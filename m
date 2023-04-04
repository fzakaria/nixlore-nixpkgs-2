From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 04 Apr 2023 16:58:19 +0000
Message-ID: <223664.r1371357307@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#pullrequestreview-1371357307
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for putting this together, @SomeoneSerge !

My main concern with this PR atm is that I don't feel that it's clear how it works. Some questions:

What is the purpose of `load_libstdcxx` and how does it work? AFAICT it has at least two modes of operation: via the tests in `default.nix` which are intended to run on Hydra, and as a sort of "mixin" for CUDA-enabled packages like TF and PyTorch. Is this correct? 

Is the intended usecase that every CUDA-enabled package would include `load_libstdcxx` in their `pythonImportsCheck`? If so, we should provide some documentation around this and how to use it.

Overall, I see the value in shipping this as it squashes a lot of important bugs. So I am bullish to get it merged, but I feel that some more explanatory comments/docs may be necessary for this to be a maintainable part of our infrastructure.
