From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: Use prebuilt z3
Date: Tue, 06 Dec 2022 19:46:14 +0000
Message-ID: <204330.rc1041388997@nixpkgs.nixlore.dev>
In-Reply-To: <204330.patch.698c7342b7c3@nixpkgs.nixlore.dev>
References: <204330@nixpkgs.nixlore.dev> <204330.patch.698c7342b7c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204330#discussion_r1041388997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -68,25 +66,22 @@ in stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [ polyml veriT vampire eprover-ho nettools ]
>      ++ lib.optionals (!stdenv.isDarwin) [ java ];
>  
> -  sourceRoot = dirname;
> +  sourceRoot = "${dirname}${lib.optionalString stdenv.isDarwin ".app"}";
> +
> +  doCheck = true;
> +  checkPhase = "bin/isabelle build -v HOL-SMT_Examples";

This should ideally be multiline
