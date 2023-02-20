From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-camera: init at 1.4.8
Date: Mon, 20 Feb 2023 05:28:00 +0000
Message-ID: <216738.rc1111467729@nixpkgs.nixlore.dev>
In-Reply-To: <216738.rc1111423108@nixpkgs.nixlore.dev>
References: <216738@nixpkgs.nixlore.dev> <216738.rc1111423108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216738#discussion_r1111467729
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/apps/deepin-camera/default.nix b/pkgs/desktops/deepin/apps/deepin-camera/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "linuxdeepin";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-p2RCetx1lgLonXZaC3umE+nDgZnp64o3iR2MgQhbisM=";
> +  };
> +
> +  patches = [ ./let_libPath_read_LD_LIBRARY_PATH.diff ];

1. Used for QLibrary,  but I don't think it's necessary，QLibrary can handle more cases than libPath 
https://github.com/linuxdeepin/deepin-camera/blob/3d3d13818a750964f2d871146f466f21d82fde85/src/src/gstvideowriter.cpp#L75

2. Get the absolute path of the dynamic library，
https://github.com/linuxdeepin/deepin-camera/blob/3d3d13818a750964f2d871146f466f21d82fde85/src/src/mainwindow.cpp#L839-L862
https://github.com/linuxdeepin/deepin-camera/blob/3d3d13818a750964f2d871146f466f21d82fde85/src/src/basepub/load_libs.c#L603
