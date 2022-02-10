From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] php80: 8.0.14 -> 8.0.15
Date: Thu, 10 Feb 2022 12:53:08 +0000
Message-ID: <158560.rc803642171@nixpkgs.nixlore.dev>
In-Reply-To: <158560.patch.3837738aa9b9@nixpkgs.nixlore.dev>
References: <158560@nixpkgs.nixlore.dev> <158560.patch.3837738aa9b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158560#discussion_r803642171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -545,11 +545,8 @@ lib.makeScope pkgs.newScope (self: with self; {
> [...]
>            doCheck = false;
> -          patches = lib.optional (php.version == "8.1.2")
> -            (fetchpatch {
> -              url = "https://github.com/php/php-src/commit/07aaa34cd418c44f7bc653fafbf49f07fc71b2bf.patch";
> -              sha256 = "sha256-EwVb09/zV2vJ8PuyLpKFCovxe6yKct0UBvishZaordM=";
> -            });
> +          patches = lib.optional (php.version == "8.1.2" || php.version == "8.0.15")
> +            ../development/interpreters/php/Fix-sockets-extension.patch;

That file does not exist.
