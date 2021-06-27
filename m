From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Godot 4.0 Package
Date: Sun, 27 Jun 2021 16:45:31 +0000
Message-ID: <128279.rc659347481@nixpkgs.nixlore.dev>
In-Reply-To: <128279.patch.ee97051a4dc3@nixpkgs.nixlore.dev>
References: <128279@nixpkgs.nixlore.dev> <128279.patch.ee97051a4dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128279#discussion_r659347481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot4/default.nix b/pkgs/development/tools/godot4/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    mkdir -p "$man/share/man/man6"
> +    cp misc/dist/linux/godot.6 "$man/share/man/man6/"
> +
> +    mkdir -p "$out"/share/{applications,icons/hicolor/scalable/apps}
> +    cp misc/dist/linux/org.godotengine.Godot.desktop "$out/share/applications/"
> +    cp icon.svg "$out/share/icons/hicolor/scalable/apps/godot.svg"
> +    cp icon.png "$out/share/icons/godot.png"
> +    substituteInPlace "$out/share/applications/org.godotengine.Godot.desktop" \

```suggestion
    mkdir -p $out/share/{applications,icons/hicolor/scalable/apps}
    cp misc/dist/linux/org.godotengine.Godot.desktop $out/share/applications/
    cp icon.svg $out/share/icons/hicolor/scalable/apps/godot.svg
    cp icon.png $out/share/icons/godot.png
    substituteInPlace $out/share/applications/org.godotengine.Godot.desktop \
```
