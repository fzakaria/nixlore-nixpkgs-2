From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add qtwayland to buildInputs
Date: Sun, 20 Nov 2022 01:35:40 +0000
Message-ID: <201860.rc1027170400@nixpkgs.nixlore.dev>
In-Reply-To: <201860.patch.679b5bde4eb4@nixpkgs.nixlore.dev>
References: <201860@nixpkgs.nixlore.dev> <201860.patch.679b5bde4eb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201860#discussion_r1027170400
X-GitHub-Login: kira-bruneau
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

`ghc_filesystem` is a build-time only dependency (it's a header only library), so it actually should be in `nativeBuildInputs`
