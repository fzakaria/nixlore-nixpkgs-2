From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zint: 2.11.0 -> 2.11.1
Date: Sun, 28 Aug 2022 18:44:52 +0000
Message-ID: <187991.rc956766797@nixpkgs.nixlore.dev>
In-Reply-To: <187991.patch.c9a8985bdb48@nixpkgs.nixlore.dev>
References: <187991@nixpkgs.nixlore.dev> <187991.patch.c9a8985bdb48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187991#discussion_r956766797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zint/default.nix b/pkgs/development/libraries/zint/default.nix
> @@ -4,35 +4,41 @@
> [...]
>  
>    postInstall = ''
> -    install -Dm644 $src/zint-qt.desktop $out/share/applications/zint-qt.desktop
> -    install -Dm644 $src/zint-qt.png $out/share/pixmaps/zint-qt.png
> -    install -Dm644 $src/frontend_qt/images/scalable/zint-qt.svg $out/share/icons/hicolor/scalable/apps/zint-qt.svg
> +    install -Dm644 -t $out/share/applications $src/zint-qt.desktop
> +    install -Dm644 -t $out/share/pixmaps $src/zint-qt.png
> +    install -Dm644 -t $out/share/icons/hicolor/scalable/apps $src/frontend_qt/images/scalable/zint-qt.svg

```suggestion
    install -Dm644 -t $out/share/applications zint-qt.desktop
    install -Dm644 -t $out/share/pixmaps zint-qt.png
    install -Dm644 -t $out/share/icons/hicolor/scalable/apps frontend_qt/images/scalable/zint-qt.svg
```
