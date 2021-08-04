From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: 0.9.0 -> 0.9.2
Date: Wed, 04 Aug 2021 14:57:29 +0000
Message-ID: <132279.rc682697718@nixpkgs.nixlore.dev>
In-Reply-To: <132279.patch.b12ba3668482@nixpkgs.nixlore.dev>
References: <132279@nixpkgs.nixlore.dev> <132279.patch.b12ba3668482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132279#discussion_r682697718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/mgba/default.nix b/pkgs/misc/emulators/mgba/default.nix
> @@ -59,9 +48,21 @@ in stdenv.mkDerivation rec {
> [...]
> +      genericName = "Game Boy Advance Emulator";
> +      categories = "Game;Emulator;";
> +      startupNotify = "false";
> +    };
> +  in
> +    ''
> +      cp -r ${desktopItem}/share/applications $out/share
> +    '';

Why not use copyDesktopItems?
