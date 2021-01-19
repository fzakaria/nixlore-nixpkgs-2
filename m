From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: init diet, irmin-chunk, mirage-block-combinators, mirage-block-ramdisk, mirage-block-unix, wodan
Date: Tue, 19 Jan 2021 07:28:10 +0000
Message-ID: <107667.rc559962102@nixpkgs.nixlore.dev>
In-Reply-To: <107667.patch.9a0070616f03@nixpkgs.nixlore.dev>
References: <107667@nixpkgs.nixlore.dev> <107667.patch.9a0070616f03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107667#discussion_r559962102
X-GitHub-Login: vbgl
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

I don’t understand this change: the `mirage-block-unix` library does not use `io-page-unix` in any way, does it?
