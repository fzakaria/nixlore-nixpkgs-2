From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Thu, 03 Mar 2022 17:22:52 +0000
Message-ID: <158098.rc818887310@nixpkgs.nixlore.dev>
In-Reply-To: <158098.patch.e22719eeabdd@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev> <158098.patch.e22719eeabdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#discussion_r818887310
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
> @@ -1,13 +1,11 @@
> [...]
>    version = "2.2.7";
> -in
> -mkDerivation {
> -  inherit pname version;
>  
>    src = fetchurl {
> -    url = "https://getcomposer.org/download/${version}/composer.phar";
> +    url = "https://github.com/composer/composer/releases/download/${version}/composer.phar";

This isn't needed. The bot already updates composer. We should fetch from upstream's preferred source unless there are issues with it.
