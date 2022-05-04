From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.mkDerivation: use lib.{fix,extends} instead of //
Date: Wed, 04 May 2022 15:57:52 +0000
Message-ID: <171543.rc865008164@nixpkgs.nixlore.dev>
In-Reply-To: <171543.patch.4d32075a0e08@nixpkgs.nixlore.dev>
References: <171543@nixpkgs.nixlore.dev> <171543.patch.4d32075a0e08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171543#discussion_r865008164
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -53,10 +53,10 @@ lib.makeScope pkgs.newScope (self: with self; {
> [...]
>  
> -  # Wrap mkDerivation to prepend pname with "php-" to make names consistent
> +  # Prepend name with "php-" to make names consistent
>    # with how buildPecl does it and make the file easier to overview.
> -  mkDerivation = { pname, ... }@args: pkgs.stdenv.mkDerivation (args // {
> -    pname = "php-${pname}";
> +  mkDerivation = attrs: (pkgs.stdenv.mkDerivation attrs).overrideAttrs(previousAttrs: {
> +    name = "php-${previousAttrs.pname}-${previousAttrs.version}";

I do not really like this much – `name` is terrible concept and IMO should not exist other than as a label for store path for easier debugging. As such, I would like to hide it from Nixpkgs as much as possible. But yeah, it is not really clear who should be responsible for it, then.

But I guess if we set it here, it should probably refer to `finalAttrs` – if someone updates a version with `overrideAttrs`, the store path name should reflect that.
