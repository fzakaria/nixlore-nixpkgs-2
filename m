From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: Add `variantSuffix`, fix `musl`+`integer-simple`
Date: Thu, 23 Sep 2021 18:07:33 +0000
Message-ID: <138524.rc715036680@nixpkgs.nixlore.dev>
In-Reply-To: <138524.rc712311811@nixpkgs.nixlore.dev>
References: <138524@nixpkgs.nixlore.dev> <138524.rc712311811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138524#discussion_r715036680
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.2-binary.nix b/pkgs/development/compilers/ghc/8.10.2-binary.nix
> @@ -139,7 +145,7 @@ in
>  stdenv.mkDerivation rec {
>    inherit version;
>  
> -  name = "ghc-${version}-binary";
> +  name = "ghc-${version}-binary${binDistUsed.variantSuffix}";

That's a good point.

I think we should do it the way you suggest.
