From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update manuskript to 0.12, add desktop file
Date: Sun, 20 Feb 2022 15:37:28 +0000
Message-ID: <142710.rc810643759@nixpkgs.nixlore.dev>
In-Reply-To: <142710.rc754393297@nixpkgs.nixlore.dev>
References: <142710@nixpkgs.nixlore.dev> <142710.rc754393297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142710#discussion_r810643759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/manuskript/default.nix b/pkgs/applications/editors/manuskript/default.nix
> @@ -28,11 +28,22 @@ python3Packages.buildPythonApplication rec {
> [...]
> +        genericName = "Manuskript";
> +        categories = "Office;";
> +      };
> +    in
> +      ''
> +        mkdir -p $out/share/${pname}
> +        cp -av  bin/ i18n/ libs/ manuskript/ resources/ icons/ $out
> +        cp -a ${desktopItem}/share/applications $out/share

You need to add runHooks to the custom installPhase https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/bucklespring/default.nix#L40-L48.
