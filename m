From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meta-fetch: etc
Date: Sun, 28 Mar 2021 15:11:05 +0000
Message-ID: <116674.rc602891066@nixpkgs.nixlore.dev>
In-Reply-To: <116674.patch.0aa8c72d8270@nixpkgs.nixlore.dev>
References: <116674@nixpkgs.nixlore.dev> <116674.patch.0aa8c72d8270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116674#discussion_r602891066
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/meta-fetch/default.nix b/pkgs/build-support/coq/meta-fetch/default.nix
> @@ -1,7 +1,6 @@
>  { lib, stdenv, fetchzip }@args:
> -let lib' = lib; in
> -let lib = import ../extra-lib.nix {lib = lib';}; in
> -with builtins; with lib;
> +let lib' = import ../extra-lib.nix {inherit lib;}; in
> +with builtins; with lib';

How about not using `with` for such a large scope at all? See:
https://nix.dev/anti-patterns/language.html#with-attrset-expression
