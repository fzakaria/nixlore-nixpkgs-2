From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune-configurator: 2.9.3 -> 3.7.1
Date: Wed, 29 Mar 2023 15:57:37 +0000
Message-ID: <223745.rc1152165876@nixpkgs.nixlore.dev>
In-Reply-To: <223745.patch.58873ca7f157@nixpkgs.nixlore.dev>
References: <223745@nixpkgs.nixlore.dev> <223745.patch.58873ca7f157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223745#discussion_r1152165876
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gsl/default.nix b/pkgs/development/ocaml-modules/gsl/default.nix
> @@ -1,18 +1,43 @@
> [...]
> -  useDune2 = true;
> -
>    minimumOCamlVersion = "4.08";
>  
> -  src = fetchurl {
> -    url = "https://github.com/mmottl/gsl-ocaml/releases/download/${version}/gsl-${version}.tbz";
> -    sha256 = "1mpzcgbrha2l8iikqbmn32668v2mnnsykxg5n5jgs0qnskn2nvrn";
> +  src = fetchFromGitHub {

I suppose you are changing to `fetchFromGithub` because patches don't apply cleanly when using release package.
