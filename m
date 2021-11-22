From: "dcbaker" <dcbaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update manuskript to 0.12, add desktop file
Date: Mon, 22 Nov 2021 18:06:52 +0000
Message-ID: <142710.rc754521138@nixpkgs.nixlore.dev>
In-Reply-To: <142710.rc754393297@nixpkgs.nixlore.dev>
References: <142710@nixpkgs.nixlore.dev> <142710.rc754393297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142710#discussion_r754521138
X-GitHub-Login: dcbaker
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

I tried that, but it doesn't seem to work by just putting it on the nativeBuildInputs when a manual `installPhase` is set, nor could I find any documentation or examples of other derivations doing that to copy. Is there some documentation I'm missing?
