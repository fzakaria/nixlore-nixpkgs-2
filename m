From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Gambit, Gerbil and libraries
Date: Wed, 15 Jul 2020 15:42:09 +0000
Message-ID: <92578.rc455150059@nixpkgs.nixlore.dev>
In-Reply-To: <92578.rc454864176@nixpkgs.nixlore.dev>
References: <92578@nixpkgs.nixlore.dev> <92578.rc454864176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92578#discussion_r455150059
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/gerbil-support.nix b/pkgs/development/compilers/gerbil/gerbil-support.nix
> @@ -13,21 +17,25 @@ rec {
> [...]
>      gerbilInputs ? [],
>      buildInputs ? [],
> -    softwareName ? "" } :
> +    softwareName ? ""} :
>      let buildInputs_ = buildInputs; in
>      gccStdenv.mkDerivation rec {
> -      inherit src meta pname version;
> +      inherit src meta pname version gerbil-package version-path;

I'm now querying the gerbil-package and version-path attributes from the packages that depend on you, to create a version file with the correct dependencies on the other version files, so I need to save them instead of just use them lexically.
