From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: build from github source
Date: Wed, 03 Jun 2020 08:16:07 +0000
Message-ID: <89329.rc434389433@nixpkgs.nixlore.dev>
In-Reply-To: <89329@nixpkgs.nixlore.dev>
References: <89329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89329#discussion_r434389433
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9635,6 +9635,8 @@ in
>      stdenv = if stdenv.cc.isClang then llvmPackages_6.stdenv else stdenv;
>    }) php74 php73 php72;
>  
> +  php-pearweb-phars = callPackage ../development/interpreters/php/pearweb-phars.nix { };

This would most probably never be needed outside of the php derivation.

So we can do the `callPackage` in the let block of the `development/interpreters/php/default.nix` file instead. And we already have `callPackage` in there.
