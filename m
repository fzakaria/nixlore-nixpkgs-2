From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grapejuice: init at 3.11.4
Date: Tue, 22 Jun 2021 00:40:09 +0000
Message-ID: <127397.rc655795582@nixpkgs.nixlore.dev>
In-Reply-To: <127397.patch.09a52f766264@nixpkgs.nixlore.dev>
References: <127397@nixpkgs.nixlore.dev> <127397.patch.09a52f766264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127397#discussion_r655795582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/grapejuice/default.nix b/pkgs/games/grapejuice/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +      --replace \$GRAPEJUICE_EXECUTABLE "$out/bin/grapejuice" \
> +      --replace \$PLAYER_ICON "grapejuice-roblox-player"
> +
> +    substituteInPlace src/grapejuice_common/assets/desktop/roblox-studio.desktop \
> +      --replace \$GRAPEJUICE_EXECUTABLE "$out/bin/grapejuice" \
> +      --replace \$STUDIO_ICON "grapejuice-roblox-studio"
> +
> +  '';

```suggestion
    substituteInPlace src/grapejuice_common/assets/desktop/grapejuice.desktop \
      --replace \$GRAPEJUICE_EXECUTABLE "$out/bin/grapejuice" \
      --replace \$GRAPEJUICE_ICON grapejuice

    substituteInPlace src/grapejuice_common/assets/desktop/roblox-player.desktop \
      --replace \$GRAPEJUICE_EXECUTABLE "$out/bin/grapejuice" \
      --replace \$PLAYER_ICON "grapejuice-roblox-player"

    substituteInPlace src/grapejuice_common/assets/desktop/roblox-app.desktop \
      --replace \$GRAPEJUICE_EXECUTABLE "$out/bin/grapejuice" \
      --replace \$PLAYER_ICON "grapejuice-roblox-player"

    substituteInPlace src/grapejuice_common/assets/desktop/roblox-studio.desktop \
      --replace \$GRAPEJUICE_EXECUTABLE "$out/bin/grapejuice" \
      --replace \$STUDIO_ICON "grapejuice-roblox-studio"
  '';
```
