From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minosoft: init at 7ba4569
Date: Wed, 09 Aug 2023 15:47:20 +0000
Message-ID: <244566.rc1288764512@nixpkgs.nixlore.dev>
In-Reply-To: <244566.rc1284784199@nixpkgs.nixlore.dev>
References: <244566@nixpkgs.nixlore.dev> <244566.rc1284784199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244566#discussion_r1288764512
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minosoft/default.nix b/pkgs/games/minosoft/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +in stdenv.mkDerivation rec {
> +  inherit pname version src;
> +
> +  nativeBuildInputs = [ gradle perl makeWrapper copyDesktopItems ];
> +
> +  desktopItems = [ desktopItem ];
> +
> +  buildPhase = ''

its not working yet, because of gradle issues. Gradle has always been finicky in Nix, sometimes it works, sometimes it doesnt. See Minestom for the fixes, as most code is originally taken by @yu-re-ka for their minestom implementation. Currently working on maybe getting gradle2nix fixed instead, to make it work using that.
