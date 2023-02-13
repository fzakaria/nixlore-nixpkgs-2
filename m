From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: expose --disable-bootstrap as disableBootstrap
Date: Mon, 13 Feb 2023 09:35:07 +0000
Message-ID: <216136.rc1104203395@nixpkgs.nixlore.dev>
In-Reply-To: <216136.patch.37fe1613cfd9@nixpkgs.nixlore.dev>
References: <216136@nixpkgs.nixlore.dev> <216136.patch.37fe1613cfd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216136#discussion_r1104203395
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -23,6 +23,7 @@
>  , langObjC
>  , langObjCpp
>  , langJit
> +, enableBootstrap ? stdenv.targetPlatform == stdenv.hostPlatform

I think `disableBootstrap ? targetPlatform != hostPlatform` is a more natural name: setting `enableBootstrap = true` will not force the bootstrap for cross-compilers.
