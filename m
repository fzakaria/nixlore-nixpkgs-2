From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] stdenv.mkDerivation: check that depsBuildX are executable on the build system
Date: Mon, 05 Dec 2022 01:21:41 +0000
Message-ID: <204387.rc1039071839@nixpkgs.nixlore.dev>
In-Reply-To: <204387.patch.7e23b3ba026c@nixpkgs.nixlore.dev>
References: <204387@nixpkgs.nixlore.dev> <204387.patch.7e23b3ba026c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204387#discussion_r1039071839
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -233,24 +234,21 @@ let
> [...]
>      sha256 = "sha256-NXlRpJGwuhzjYRJjki/ux4zNWB3dwkpEawM+JazyQqE=";
>    };
>  
>    # Maint version
>    perl536 = common {
> -    perl = pkgs.perl536;
> -    buildPerl = buildPackages.perl536;
> +    self = __splicedPackages.perl536;

preparation for doing splicing like in python
