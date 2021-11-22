From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update manuskript to 0.12, add desktop file
Date: Mon, 22 Nov 2021 15:35:02 +0000
Message-ID: <142710.rc754393297@nixpkgs.nixlore.dev>
In-Reply-To: <142710.patch.4fe974795d6a@nixpkgs.nixlore.dev>
References: <142710@nixpkgs.nixlore.dev> <142710.patch.4fe974795d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142710#discussion_r754393297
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

Please use copyDesktopItems instead of copying manually.
