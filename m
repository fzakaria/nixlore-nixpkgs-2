From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tbb: install pkg-config file
Date: Tue, 11 May 2021 15:17:33 +0000
Message-ID: <122587.rc630274367@nixpkgs.nixlore.dev>
In-Reply-To: <122587.patch.d8258b513d6a@nixpkgs.nixlore.dev>
References: <122587@nixpkgs.nixlore.dev> <122587.patch.d8258b513d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122587#discussion_r630274367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -1,22 +1,46 @@
> [...]
> +    (fetchurl {
> +      url = "https://github.com/openembedded/meta-openembedded/raw/39185eb1d1615e919e3ae14ae63b8ed7d3e5d83f/meta-oe/recipes-support/tbb/tbb/GLIBC-PREREQ-is-not-defined-on-musl.patch";
> +      sha256 = "gUfXQ9OZQ82qD6brgauBCsKdjLvyHafMc18B+KxZoYs=";
> +    })
>  
> -  makeFlags = optional (compiler != null) "compiler=${compiler}"
> -    ++ optional (stdver != null) "stdver=${stdver}";
> +    (fetchurl {

Please use fetchpatch.
