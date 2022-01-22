From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: 8.1.1 -> 8.1.2
Date: Sat, 22 Jan 2022 20:34:06 +0000
Message-ID: <156179.rc790182377@nixpkgs.nixlore.dev>
In-Reply-To: <156179.rc790181975@nixpkgs.nixlore.dev>
References: <156179@nixpkgs.nixlore.dev> <156179.rc790181975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156179#discussion_r790182377
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -540,7 +540,12 @@ lib.makeScope pkgs.newScope (self: with self; {
> [...]
>            doCheck = false;
>          }
> -        { name = "sockets"; doCheck = false; }
> +        {
> +          name = "sockets";
> +          doCheck = false;
> +          patches = lib.optional (lib.versionAtLeast php.version "8.1.2")
> +            ../development/interpreters/php/7981.patch;

Oooh never used that yet! Going to update the patch.
