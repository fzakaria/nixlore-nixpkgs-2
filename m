From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 12:55:28 +0000
Message-ID: <186564.rc945695676@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.8344f3e888ce@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.8344f3e888ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945695676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cdemu/gui.nix b/pkgs/applications/emulators/cdemu/gui.nix
> @@ -8,10 +8,10 @@ let
>    };
>    inherit (python3Packages) python pygobject3;
>  in callPackage pkg {
> -  buildInputs = [ python pygobject3 gtk3 glib libnotify intltool makeWrapper
> +  buildInputs = [ python pygobject3 gtk3 glib libnotify intltool
>                    gnome.adwaita-icon-theme gdk-pixbuf librsvg ];

```suggestion
  buildInputs = [
    python pygobject3 gtk3 glib libnotify
    gnome.adwaita-icon-theme gdk-pixbuf librsvg
  ];
```
