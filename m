From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ipe: add desktop file
Date: Wed, 20 Oct 2021 09:24:44 +0000
Message-ID: <141879.rc732580552@nixpkgs.nixlore.dev>
In-Reply-To: <141879.patch.942b9154467b@nixpkgs.nixlore.dev>
References: <141879@nixpkgs.nixlore.dev> <141879.patch.942b9154467b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141879#discussion_r732580552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ipe/default.nix b/pkgs/applications/graphics/ipe/default.nix
> @@ -42,19 +44,40 @@ mkDerivation rec {
> [...]
> +        mimeType = "text/xml;application/pdf";
> +        categories = "Graphics;Qt;";
> +        extraDesktopEntries = {
> +          StartupWMClass = "ipe";
> +          StartupNotify = "true";
> +        };
> +      })
> +  ];

```suggestion
    (makeDesktopItem {
      name = pname;
      desktopName = "Ipe";
      genericName = "Drawing editor";
      comment = "A drawing editor for creating figures in PDF format";
      exec = "ipe";
      icon = "ipe";
      mimeType = "text/xml;application/pdf";
      categories = "Graphics;Qt;";
      extraDesktopEntries = {
        StartupWMClass = "ipe";
        StartupNotify = "true";
      };
    })
  ];
```
