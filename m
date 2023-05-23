From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/no-x-libs: fix gst_all_1.gst_plugins_good
Date: Tue, 23 May 2023 23:00:06 +0000
Message-ID: <231185.rc1203125926@nixpkgs.nixlore.dev>
In-Reply-To: <231185.patch.2e261a4c35a2@nixpkgs.nixlore.dev>
References: <231185@nixpkgs.nixlore.dev> <231185.patch.2e261a4c35a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231185#discussion_r1203125926
X-GitHub-Login: lilyinstarlight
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

Can you link the upstream meson issue in the comment here?
