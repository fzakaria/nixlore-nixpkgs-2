From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Wed, 14 Dec 2022 03:18:45 +0000
Message-ID: <205351.rc1047972317@nixpkgs.nixlore.dev>
In-Reply-To: <205351.rc1044813928@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev> <205351.rc1044813928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#discussion_r1047972317
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
> @@ -2,11 +2,10 @@
>  , opencv3, gtest, blas, gomp, llvmPackages, perl
>  , cudaSupport ? config.cudaSupport or false, cudaPackages ? {}, nvidia_x11
>  , cudnnSupport ? cudaSupport
> -, cudaCapabilities ? [ "3.7" "5.0" "6.0" "7.0" "7.5" "8.0" "8.6" ]

> If I implement a consistent cudaCapabilities to all the libraries, I would need to locally use the mappers to translate them into the variants need for the builder tools. I prefer this route, but it is less clean.

Yes, this is what I was thinking. I'm assuming that this kind of translation must be done on a per-package basis anyhow? Thus is the price of normalization?

> But from a more practical standpoint, I cannot think of many real-world scenarios where you want your Tensorflow to be compiled for a different set of Cuda architectures than your Pytorch. Is it really something we expect people to do? If so, would an intermediate (for overrideAttr) be enough?

The use case I had in mind was for someone working with a cloud VM who wants to use one VM/GPU spec for some software and a different VM/GPU spec for other software. In a desktop situation, a user might have two GPUs of different models. But on second thought, I concede that these are relatively unique scenarios and workarounds are still possible. Happy to proceed here however you feel is most straightforward
