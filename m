From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runelite: 2.0.0 -> 2.1.5
Date: Wed, 26 May 2021 01:11:26 +0000
Message-ID: <124427.rc639333952@nixpkgs.nixlore.dev>
In-Reply-To: <124427.patch.0ea6b9ba2960@nixpkgs.nixlore.dev>
References: <124427@nixpkgs.nixlore.dev> <124427.patch.0ea6b9ba2960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124427#discussion_r639333952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runelite/default.nix b/pkgs/games/runelite/default.nix
> @@ -1,53 +1,65 @@
> [...]
> +    echo "Categories=Game" >> $out/share/applications/RuneLite.desktop
>  
> -    makeWrapper ${jre}/bin/java $out/bin/runelite \
> -    --add-flags "-jar $out/share/runelite/RuneLite.jar"
> +    # RuneLite looks for `.so` files in $PWD/natives, so ensure that we set the PWD to the right place
> +    makeWrapper ${pkgs.jre}/bin/java $out/bin/runelite \
> +      --run "cd $out" \
> +      --prefix LD_LIBRARY_PATH : "${pkgs.xorg.libXxf86vm}/lib" \

```suggestion
    # RuneLite looks for `.so` files in $PWD/natives, so ensure that we set the PWD to the right place
    makeWrapper ${jre}/bin/java $out/bin/runelite \
      --run "cd $out" \
      --prefix LD_LIBRARY_PATH : "${xorg.libXxf86vm}/lib" \
```
