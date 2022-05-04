From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.mkDerivation: use lib.{fix,extends} instead of //
Date: Wed, 04 May 2022 16:18:15 +0000
Message-ID: <171543.rc865027327@nixpkgs.nixlore.dev>
In-Reply-To: <171543.patch.4d32075a0e08@nixpkgs.nixlore.dev>
References: <171543@nixpkgs.nixlore.dev> <171543.patch.4d32075a0e08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171543#discussion_r865027327
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -53,10 +53,10 @@ lib.makeScope pkgs.newScope (self: with self; {
> [...]
>    };
>  
> -  # Wrap mkDerivation to prepend pname with "php-" to make names consistent
> +  # Prepend name with "php-" to make names consistent
>    # with how buildPecl does it and make the file easier to overview.
> -  mkDerivation = { pname, ... }@args: pkgs.stdenv.mkDerivation (args // {
> -    pname = "php-${pname}";
> +  mkDerivation = attrs: (pkgs.stdenv.mkDerivation attrs).overrideAttrs(finalAttrs: _: {

```suggestion
  mkDerivation = attrs: (pkgs.stdenv.mkDerivation attrs).overrideAttrs (finalAttrs: _previousAttrs: {
```
