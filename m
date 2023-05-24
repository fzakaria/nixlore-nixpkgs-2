From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/no-x-libs: add gst-plugins-bad, gst-plugins-rs
Date: Wed, 24 May 2023 18:39:16 +0000
Message-ID: <231891.rc1204619485@nixpkgs.nixlore.dev>
In-Reply-To: <231891.rc1203135834@nixpkgs.nixlore.dev>
References: <231891@nixpkgs.nixlore.dev> <231891.rc1203135834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231891#discussion_r1204619485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -137,6 +138,12 @@ stdenv.mkDerivation rec {
>      '';
>    };
>  
> +  # gstreamer-gl-* detection is broken due to an upstream meson issue
> +  postPatch = lib.optionalString (!gst-plugins-base.glEnabled) ''
> +    substituteInPlace meson.build \
> +      --replace "['gstreamer-gl-1.0', 'gst-plugins-base', 'gst_gl_dep', 'gstgl']," ""
> +  '';

I can't find the upstream issue that mentioned that anymore
