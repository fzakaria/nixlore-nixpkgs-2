From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meson: 0.57.1 -> 0.59.2, gst-plugins-base 1.18.4 -> 1.18.5
Date: Fri, 05 Nov 2021 17:15:35 +0000
Message-ID: <140545.rc743843897@nixpkgs.nixlore.dev>
In-Reply-To: <140545.patch.44f989db83b4@nixpkgs.nixlore.dev>
References: <140545@nixpkgs.nixlore.dev> <140545.patch.44f989db83b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140545#discussion_r743843897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -93,27 +93,18 @@
> [...]
>    };
> 
>    patches = [
>      # Use pkgconfig to inject the includedirs
>      ./fix_pkgconfig_includedir.patch
> -  ] ++ lib.optionals stdenv.isDarwin [
> -    # Fix “error: cannot initialize a parameter of type 'unsigned long *' with an rvalue of type 'typename std::remove_reference<decltype(*(&opencv_dilate_erode_type))>::type *' (aka 'volatile unsigned long *')” on Darwin.
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
