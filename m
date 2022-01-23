From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: 8.1.1 -> 8.1.2
Date: Sun, 23 Jan 2022 12:21:22 +0000
Message-ID: <156179.rc790268822@nixpkgs.nixlore.dev>
In-Reply-To: <156179.rc790268608@nixpkgs.nixlore.dev>
References: <156179@nixpkgs.nixlore.dev> <156179.rc790268608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156179#discussion_r790268822
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -540,7 +540,15 @@ lib.makeScope pkgs.newScope (self: with self; {
> [...]
>          }
> -        { name = "sockets"; doCheck = false; }
> +        {
> +          name = "sockets";
> +          doCheck = false;
> +          patches = lib.optional (php.version == "8.1.2")
> +            (fetchpatch {
> +              url = "https://patch-diff.githubusercontent.com/raw/php/php-src/pull/7981.patch";

PR has been merged, should we take that in account too ?
