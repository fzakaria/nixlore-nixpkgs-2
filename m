From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/no-x-libs: fix gst_all_1.gst_plugins_good
Date: Thu, 25 May 2023 22:04:01 +0000
Message-ID: <231185.rc1206045096@nixpkgs.nixlore.dev>
In-Reply-To: <231185.rc1203125926@nixpkgs.nixlore.dev>
References: <231185@nixpkgs.nixlore.dev> <231185.rc1203125926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231185#discussion_r1206045096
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

Is this `substituteInPlace` even necessary? It seems to have been a while ago, but I just tried this PR without that `substituteInPlace` and it seems to have built fine (it just says gstreamer-gl was not found and moves on)
