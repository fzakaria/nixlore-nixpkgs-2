From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: fix build, binaries and udev rules
Date: Sat, 18 Jun 2022 11:54:16 +0000
Message-ID: <177658.rc900851051@nixpkgs.nixlore.dev>
In-Reply-To: <177658.rc900481199@nixpkgs.nixlore.dev>
References: <177658@nixpkgs.nixlore.dev> <177658.rc900481199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177658#discussion_r900851051
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tiscamera/default.nix b/pkgs/os-specific/linux/tiscamera/default.nix
> @@ -90,11 +117,24 @@ stdenv.mkDerivation rec {
> [...]
>    checkPhase = "ctest --force-new-ctest-process -E gstreamer";
>  
> +  # wrapGAppsHook: make sure we add ourselves to the introspection
> +  # and gstreamer paths.
> +  GI_TYPELIB_PATH = "${placeholder "out"}/lib/girepository-1.0";
> +  GST_PLUGIN_SYSTEM_PATH_1_0 = "${placeholder "out"}/lib/gstreamer-1.0";
> +
> +  QT_PLUGIN_PATH = optionalString withGui "${libsForQt5.qtbase.bin}/${libsForQt5.qtbase.qtPluginPrefix}";

Fixed in #178139.
