From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/no-x-libs: fix gst_all_1.gst_plugins_good
Date: Wed, 24 May 2023 19:12:35 +0000
Message-ID: <231185.rc1204651924@nixpkgs.nixlore.dev>
In-Reply-To: <231185.rc1203125926@nixpkgs.nixlore.dev>
References: <231185@nixpkgs.nixlore.dev> <231185.rc1203125926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231185#discussion_r1204651924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -158,14 +158,18 @@ stdenv.mkDerivation rec {
> [...]
>      "-Drpicamsrc=disabled"
>    ];
>  
>    postPatch = ''
>      patchShebangs \
>        scripts/extract-release-date-from-doap-file.py
> +  ''
> +  # gstreamer-gl-* detection is broken due to an upstream meson issue

I don't know if there is some. There is a code comment https://gitlab.freedesktop.org/gstreamer/gst-plugins-good/-/blob/discontinued-for-monorepo/meson.build#L321-324 which was added in https://gitlab.freedesktop.org/gstreamer/gst-plugins-good/-/merge_requests/680
