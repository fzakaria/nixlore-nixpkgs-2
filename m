From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lagrange:_1.7.3_=E2=86=92_1.9.0?=
Date: Mon, 08 Nov 2021 09:44:18 +0000
Message-ID: <144434.rc744554025@nixpkgs.nixlore.dev>
In-Reply-To: <144434.rc741923942@nixpkgs.nixlore.dev>
References: <144434@nixpkgs.nixlore.dev> <144434.rc741923942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144434#discussion_r744554025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/lagrange/default.nix b/pkgs/applications/networking/browsers/lagrange/default.nix
> @@ -13,37 +13,36 @@
> [...]
>      fetchSubmodules = true;
>    };
>  
>    postPatch = ''
>      rm -r lib/fribidi lib/harfbuzz
> +
> +    sed -i 's|AND EXISTS.*/lib/fribidi||' Depends.cmake
> +    sed -i 's|AND EXISTS.*/lib/harfbuzz/CMakeLists.txt||' Depends.cmake

To escape it for nix you would need ``''${CMAKE``. Maybe the bash part needs more,
