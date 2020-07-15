From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Gambit, Gerbil and libraries
Date: Wed, 15 Jul 2020 19:45:53 +0000
Message-ID: <92578.rc455299665@nixpkgs.nixlore.dev>
In-Reply-To: <92578.rc454864176@nixpkgs.nixlore.dev>
References: <92578@nixpkgs.nixlore.dev> <92578.rc454864176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92578#discussion_r455299665
X-GitHub-Login: 7c6f434c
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

Maybe it should be in `passthru` then? No difference for downstream use, but names with `-` in direct `mkDerivation` arguments (that tries to export things as environment variables during the build) look suspicious.
