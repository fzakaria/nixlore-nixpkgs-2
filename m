From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ocaml lsp improvements
Date: Sat, 11 Sep 2021 20:12:51 +0000
Message-ID: <136152.rc706664692@nixpkgs.nixlore.dev>
In-Reply-To: <136152.patch.b5e4525ca9bc@nixpkgs.nixlore.dev>
References: <136152@nixpkgs.nixlore.dev> <136152.patch.b5e4525ca9bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136152#discussion_r706664692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
> @@ -31,9 +31,17 @@ buildDunePackage rec {
>    useDune2 = true;
>    minimumOCamlVersion = "4.06";
>  
> -  buildInputs = [ yojson stdlib-shims ocaml-syntax-shims ];
> +  buildInputs =
> +    if lib.versionAtLeast version "1.7.0" then
> +      [ ]

Why not use lib.optional?
