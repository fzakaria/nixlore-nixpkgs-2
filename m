From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Sat, 22 Aug 2020 06:03:56 +0000
Message-ID: <95824.rc475051963@nixpkgs.nixlore.dev>
In-Reply-To: <95824.patch.59eecacd2d2c@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev> <95824.patch.59eecacd2d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#discussion_r475051963
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/2/default.nix b/pkgs/development/python-modules/tensorflow/2/default.nix
> @@ -272,31 +269,26 @@ let
>        runHook postConfigure
>      '';
>  
> -    # FIXME: Tensorflow uses dlopen() for CUDA libraries.
> -    NIX_LDFLAGS = lib.optionalString cudaSupport "-lcudart -lcublas -lcufft -lcurand -lcusolver -lcusparse -lcudnn";

I think removing this changed things on non-NixOS. IIRC before, Tensorflow would like against these libraries from the Nix derivations. Now importing Tensorflow fails and I have to provide these libraries in `LD_LIBRARY_PATH`. I'll test if adding this again fixes this.
