From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-portals: add portals to systemPackages
Date: Sun, 09 Jan 2022 16:18:34 +0000
Message-ID: <148344.rc780801918@nixpkgs.nixlore.dev>
In-Reply-To: <148344.patch.e9c491052479@nixpkgs.nixlore.dev>
References: <148344@nixpkgs.nixlore.dev> <148344.patch.e9c491052479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148344#discussion_r780801918
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
> @@ -54,13 +54,18 @@ with lib;
> [...]
>        ];
>  
>        services.dbus.packages  = packages;
>        systemd.packages = packages;
> +      # fixes screen sharing on plasmawayland on non-chromium apps by linking
> +      # share/applications/*.desktop files
> +      # see https://github.com/NixOS/nixpkgs/issues/145174
> +      environment.systemPackages = packages;

```suggestion
      environment.systemPackages = [(pkgs.runCommand "xdg-desktop-portal-desktops" {} ''
        mkdir -p "$out/share/applications/"
        cp "${pkgs.xdg-desktop-portal-gtk}/share/applications"/* "$out/share/applications/"
        cp "${pkgs.xdg-desktop-portal-kde}/share/applications"/* "$out/share/applications/"
      '')];
```

And drop the `environment.pathsToLink` bit.
