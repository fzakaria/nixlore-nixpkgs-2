From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add qtwayland to buildInputs
Date: Sun, 20 Nov 2022 21:47:35 +0000
Message-ID: <201860.rc1027358851@nixpkgs.nixlore.dev>
In-Reply-To: <201860.rc1027170400@nixpkgs.nixlore.dev>
References: <201860@nixpkgs.nixlore.dev> <201860.rc1027170400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201860#discussion_r1027358851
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

Hmm, yeah I'd expect anything that doesn't end up as a runtime input to be in `nativeBuildInputs`, but it seems like the rest of nixpkgs is pretty inconsistent about this, so I think this is ok!

I suppose it's possible to have a package that generates different headers based on platform. I doubt that's common, but I could see why you'd prefer `buildInputs` in those cases, and then prefer it in general when you're not sure.
