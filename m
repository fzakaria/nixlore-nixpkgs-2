From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst_all_1.gst-plugins-good: fix building rpicamsrc
Date: Wed, 26 Jul 2023 10:41:26 +0000
Message-ID: <217085.rc1274771513@nixpkgs.nixlore.dev>
In-Reply-To: <217085.patch.d6fe1820db37@nixpkgs.nixlore.dev>
References: <217085@nixpkgs.nixlore.dev> <217085.patch.d6fe1820db37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217085#discussion_r1274771513
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -45,7 +45,7 @@
>  , enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform, hotdoc
>  }:
>  
> -assert raspiCameraSupport -> (stdenv.isLinux && stdenv.isAarch64);
> +assert raspiCameraSupport -> (stdenv.isLinux && stdenv.isAarch32);

Actually this is a bit of a minor nit, but do you think you add a comment to this linking to the MMAL issue?

That way it's clear why it won't work on aarch64 even when the upstream gstreamer meson file does imply it is supported on aarch32 and aarch64
