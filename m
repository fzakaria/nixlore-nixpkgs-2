From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/no-x-libs: add gst-plugins-bad, gst-plugins-rs
Date: Tue, 23 May 2023 23:11:57 +0000
Message-ID: <231891.rc1203135834@nixpkgs.nixlore.dev>
In-Reply-To: <231891.patch.34cdc0a9f9c0@nixpkgs.nixlore.dev>
References: <231891@nixpkgs.nixlore.dev> <231891.patch.34cdc0a9f9c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231891#discussion_r1203135834
X-GitHub-Login: lilyinstarlight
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

Look at the `preConfigure` hook which already does this on non-aarch64-darwin. It needs to be conditionalized on `gst-plugins-base.glEnabled` instead and then this should be automatic

(edit: Also in the gst-plugins-rs case it is due to a meson conditional that makes assumptions it shouldn't rather than a meson bug, so the comment here would be a bit outdated)
