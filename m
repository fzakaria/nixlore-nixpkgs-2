From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Gambit, Gerbil and libraries
Date: Wed, 22 Jul 2020 04:53:16 +0000
Message-ID: <92578.rc458533204@nixpkgs.nixlore.dev>
In-Reply-To: <92578.rc454864176@nixpkgs.nixlore.dev>
References: <92578@nixpkgs.nixlore.dev> <92578.rc454864176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92578#discussion_r458533204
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

(checked: it gets into `.drv` file but not into the actual environment, the most fragile combination, I guess…)
