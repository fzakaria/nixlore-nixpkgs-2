From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Tue, 09 Nov 2021 11:20:44 +0000
Message-ID: <143525.rc745520888@nixpkgs.nixlore.dev>
In-Reply-To: <143525.rc744535947@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.rc744535947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r745520888
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libtorch/bin.nix b/pkgs/development/libraries/science/math/libtorch/bin.nix
> @@ -18,10 +17,11 @@ let
> [...]
>    # that the CUDA toolkit for `passthru.tests` is still
>    # up-to-date.
> -  version = "1.9.0";
> +  version = "1.10.0";
>    device = if cudaSupport then "cuda" else "cpu";
>    srcs = import ./binary-hashes.nix version;
>    unavailable = throw "libtorch is not available for this platform";
> +  libcxx-for-libtorch = if stdenv.hostPlatform.system == "x86_64-darwin" then libcxx else stdenv.cc.cc.lib;

aarch64-darwin is not supported.
