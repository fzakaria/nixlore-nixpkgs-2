From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 12:29:42 +0000
Message-ID: <126894.rc652640439@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.1e7f88a5235c@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.1e7f88a5235c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r652640439
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/camlp5/default.nix b/pkgs/development/tools/ocaml/camlp5/default.nix
> @@ -4,12 +4,13 @@ if lib.versionOlder ocaml.version "4.02"
> [...]
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {
>  
> -  name = "camlp5-7.14";
> +  pname = "camlp5";
> +  version = "7.14";
>  
>    src = fetchzip {

This can be replaced by `fetchFromGitHub` with `rev = "rel${builtins.replaceStrings [ "." ] [ "" ] version}"`.
