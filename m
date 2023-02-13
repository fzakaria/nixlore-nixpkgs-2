From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {deepin/dde}-kwin: init
Date: Mon, 13 Feb 2023 01:41:15 +0000
Message-ID: <215075.rc1103923844@nixpkgs.nixlore.dev>
In-Reply-To: <215075.rc1103618244@nixpkgs.nixlore.dev>
References: <215075@nixpkgs.nixlore.dev> <215075.rc1103618244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215075#discussion_r1103923844
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/deepin-kwin/default.nix b/pkgs/desktops/deepin/core/deepin-kwin/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +    xorg.libXcursor
> +    xorg.xcbutilcursor
> +    xorg.libXtst
> +  ];
> +
> +  cmakeFlags = [
> +    "-DKWIN_BUILD_RUNNERS=OFF"
> +    "-DDEFINE_DDE_DOCK_PATH=/run/current-system/sw/bin"

https://github.com/linuxdeepin/deepin-kwin/blob/86a4db4cc1cf82c92719c2644086ac4110df4c99/src/effects/screenshot/screenshotdbusinterface1.cpp#L513
Used for blocking the notification when dde-dock calling the screenshot interface，the preview function of  dde-dock will frequently call this interface
