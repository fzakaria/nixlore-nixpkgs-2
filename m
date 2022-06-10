From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: Add support for butteraugli and vmaf tunes
Date: Fri, 10 Jun 2022 10:48:06 +0000
Message-ID: <159461.rc894398443@nixpkgs.nixlore.dev>
In-Reply-To: <159461.rc894376164@nixpkgs.nixlore.dev>
References: <159461@nixpkgs.nixlore.dev> <159461.rc894376164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159461#discussion_r894398443
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18172,7 +18172,10 @@ with pkgs;
>  
>    libantlr3c = callPackage ../development/libraries/libantlr3c {};
>  
> -  libaom = callPackage ../development/libraries/libaom { };
> +  libaom = callPackage ../development/libraries/libaom {
> +    # Remove circular dependency for libavif
> +    libjxl = libjxl.override { enableDocs = false; };

I guess lazy loading means it never actually checked once it started building?

anyways, fixed
