From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:53:42 +0000
Message-ID: <108366.rc607379668@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.ffcdd69c47a3@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.ffcdd69c47a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607379668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/system-settings/default.nix b/pkgs/desktops/lomiri/system-settings/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace '$''\{CMAKE_INSTALL_PREFIX}/$''\{LIBDIR}' '$''\{LIBDIR}'
> +  '';
> +
> +  nativeBuildInputs = [ cmake pkg-config intltool ];
> +
> +  buildInputs = [ qtbase qtdeclarative upower accountsservice_0642 geonames click gsettings-qt gtk3 gnome3.gnome-desktop.dev trust-store libqtdbusmock libqtdbustest xvfb_run polkit ];

```suggestion
  buildInputs = [ qtbase qtdeclarative upower accountsservice_0642 geonames click gsettings-qt gtk3
    gnome3.gnome-desktop.dev trust-store libqtdbusmock libqtdbustest xvfb_run polkit ];
```
