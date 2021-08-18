From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Fix overriding + `overrideAttrs`
Date: Wed, 18 Aug 2021 12:35:52 +0000
Message-ID: <134463.rc691194009@nixpkgs.nixlore.dev>
In-Reply-To: <134463.rc690631189@nixpkgs.nixlore.dev>
References: <134463@nixpkgs.nixlore.dev> <134463.rc690631189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134463#discussion_r691194009
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -31,52 +55,52 @@ rec {
> [...]
> -    { mkDerivation = args: stdenv.mkDerivation (args // {
> +  makeStaticLibraries = stdenv:
> +    stdenv.override (old: {
> +      mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
>          dontDisableStatic = true;
> -      } // pkgs.lib.optionalAttrs (!(args.dontAddStaticConfigureFlags or false)) {
> +      } // lib.optionalAttrs (!(args.dontAddStaticConfigureFlags or false)) {
>          configureFlags = (args.configureFlags or []) ++ [

yes this regression has been there since the introduction of dontAddStaticConfigureFlags
