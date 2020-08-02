From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Gambit, Gerbil and libraries
Date: Sun, 02 Aug 2020 18:09:09 +0000
Message-ID: <92578.rc464106418@nixpkgs.nixlore.dev>
In-Reply-To: <92578.rc454864176@nixpkgs.nixlore.dev>
References: <92578@nixpkgs.nixlore.dev> <92578.rc454864176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92578#discussion_r464106418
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

OK, I'm now using `passthru` for `gerbil-package` and `version-path`.
