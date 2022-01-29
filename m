From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] key: 2.6.3 -> 2.10.0
Date: Sat, 29 Jan 2022 03:13:25 +0000
Message-ID: <155897.rc794990516@nixpkgs.nixlore.dev>
In-Reply-To: <155897.patch.48a133a0667a@nixpkgs.nixlore.dev>
References: <155897@nixpkgs.nixlore.dev> <155897.patch.48a133a0667a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155897#discussion_r794990516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/key/default.nix b/pkgs/applications/science/logic/key/default.nix
> @@ -1,52 +1,87 @@
> [...]
> -    # Wrong version in the code. On next version change 2.5 to ${version}:
> -    unzip deployment/key-2.5_${gitRevision}.zip -d $out/share/java
> +    cp key.ui/build/libs/key-*-exe.jar $out/share/java/KeY.jar
>      mkdir -p $out/bin
> +    mkdir -p $out/share/applications
> +    mkdir -p $out/share/icons/hicolor/256x256/apps
> +    cp key.ui/src/main/resources/de/uka/ilkd/key/gui/images/key-color-icon-square.png $out/share/icons/hicolor/256x256/apps/key.png
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications

Please use copyDesktopItems instead. Then we also do not need to create `$out/share/applications`.
