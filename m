From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Tue, 06 Jun 2023 16:37:18 +0000
Message-ID: <229551.rc1219971724@nixpkgs.nixlore.dev>
In-Reply-To: <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1219971724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +    (cd public/icons
> +      for img in *png; do
> +        dimensions=''${img#favicon-}
> +        dimensions=''${dimensions%.png}
> +        mkdir -p $out/share/icons/hicolor/$dimensions/apps
> +        cp $img $out/share/icons/hicolor/$dimensions/apps/${pname}.png
> +      done)

```suggestion
    cd public/icons
    for img in *png; do
      dimensions=''${img#favicon-}
      dimensions=''${dimensions%.png}
      mkdir -p $out/share/icons/hicolor/$dimensions/apps
      cp $img $out/share/icons/hicolor/$dimensions/apps/${pname}.png
    done
    cd ../..
```
