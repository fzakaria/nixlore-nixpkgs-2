From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antimony: add desktop item
Date: Tue, 01 Jun 2021 16:32:37 +0000
Message-ID: <124891.rc643270292@nixpkgs.nixlore.dev>
In-Reply-To: <124891.patch.b80463f8d574@nixpkgs.nixlore.dev>
References: <124891@nixpkgs.nixlore.dev> <124891.patch.b80463f8d574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124891#discussion_r643270292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/antimony/default.nix b/pkgs/applications/graphics/antimony/default.nix
> @@ -27,12 +44,19 @@ in
> [...]
>        libpng python3 python3.pkgs.boost
>        libGLU libGL qtbase ncurses
>      ];
>  
> -    nativeBuildInputs = [ cmake flex lemon wrapQtAppsHook ];
> +    nativeBuildInputs = [ cmake flex lemon wrapQtAppsHook copyDesktopItems ];
> +
> +    desktopItems = [ desktopItem ];

```suggestion
    desktopItems = [ 
      (makeDesktopItem {
        name = "antimony";
        desktopName = "Antimony";
        comment="Tree-based Modeler";
        genericName = "CAD Application";
        exec = "antimony %f";
        icon = "antimony";
        terminal = "false";
        categories = "Graphics;Science;Engineering";
        mimeType = "application/x-extension-sb;application/x-antimony;";
        extraEntries = ''
          StartupWMClass=antimony
          Version=1.0
        '';
      })
    ];
```
