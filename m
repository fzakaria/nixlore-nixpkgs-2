From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add qtwayland to buildInputs
Date: Sun, 20 Nov 2022 09:59:18 +0000
Message-ID: <201860.rc1027259969@nixpkgs.nixlore.dev>
In-Reply-To: <201860.rc1027170400@nixpkgs.nixlore.dev>
References: <201860@nixpkgs.nixlore.dev> <201860.rc1027170400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201860#discussion_r1027259969
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -41,8 +43,15 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ qtbase qtsvg zlib quazip tomlplusplus ];
> +  nativeBuildInputs = [ extra-cmake-modules cmake file jdk wrapQtAppsHook ];
> +  buildInputs = [
> +    qtbase
> +    qtsvg
> +    zlib
> +    quazip
> +    ghc_filesystem

This was discussed a in another PR as well. Not sure how to handle this exactly https://github.com/NixOS/nixpkgs/pull/196624#discussion_r998594889
