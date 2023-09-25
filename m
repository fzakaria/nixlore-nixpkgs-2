From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.rrd: init at 2.0.3
Date: Mon, 25 Sep 2023 15:48:07 +0000
Message-ID: <257246.rc1336082016@nixpkgs.nixlore.dev>
In-Reply-To: <257246.patch.043f59d849cf@nixpkgs.nixlore.dev>
References: <257246@nixpkgs.nixlore.dev> <257246.patch.043f59d849cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257246#discussion_r1336082016
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-pecl.nix b/pkgs/build-support/php/build-pecl.nix
> @@ -8,10 +8,9 @@
> [...]
>  , postPhpize ? ""
>  , makeFlags ? [ ]
> -, src ? fetchurl {
> +, src ? fetchurl ({
>      url = "https://pecl.php.net/get/${pname}-${version}.tgz";
> -    inherit (args) sha256;
> -  }
> +  } // lib.filterAttrs (attrName: _: lib.elem attrName [ "sha256" "hash" ]) args)

beautiful :heart_eyes:
