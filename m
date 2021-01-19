From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: init diet, irmin-chunk, mirage-block-combinators, mirage-block-ramdisk, mirage-block-unix, wodan
Date: Tue, 19 Jan 2021 08:29:41 +0000
Message-ID: <107667.rc559993139@nixpkgs.nixlore.dev>
In-Reply-To: <107667.rc559962102@nixpkgs.nixlore.dev>
References: <107667@nixpkgs.nixlore.dev> <107667.rc559962102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107667#discussion_r559993139
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-block-unix/default.nix b/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
> @@ -15,7 +15,8 @@ buildDunePackage rec {
>  
>    minimumOCamlVersion = "4.06";
>  
> -  propagatedBuildInputs = [ cstruct-lwt logs mirage-block rresult uri ];
> +  propagatedBuildInputs =
> +    [ cstruct-lwt io-page-unix logs mirage-block rresult uri ];

Its listed as a dependency, but somehow not used during the checkPhase: https://opam.ocaml.org/packages/mirage-block-unix/
