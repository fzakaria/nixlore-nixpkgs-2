From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add qtwayland to buildInputs
Date: Sun, 20 Nov 2022 10:07:00 +0000
Message-ID: <201860.rc1027261017@nixpkgs.nixlore.dev>
In-Reply-To: <201860.rc1027170400@nixpkgs.nixlore.dev>
References: <201860@nixpkgs.nixlore.dev> <201860.rc1027170400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201860#discussion_r1027261017
X-GitHub-Login: muscaln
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

Actually it doesn't matter since it's just a header-only library. I looked at a few packages and all of them handled header-only libraries in `buildInputs`. Let's just follow rest of nixpkgs.
