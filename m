From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: 0.9.8 -> 0.9.9
Date: Sun, 16 Jan 2022 19:08:41 +0000
Message-ID: <155243.rc785482825@nixpkgs.nixlore.dev>
In-Reply-To: <155243.rc785478781@nixpkgs.nixlore.dev>
References: <155243@nixpkgs.nixlore.dev> <155243.rc785478781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155243#discussion_r785482825
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -50,7 +51,7 @@ stdenv.mkDerivation rec {
>    strictDeps = false;
>  
>    buildInputs = with lib;
> -    [ wayland wlroots gtkmm3 libsigcxx jsoncpp spdlog gtk-layer-shell howard-hinnant-date libxkbcommon ]
> +    [ wayland wlroots gtkmm3 libsigcxx jsoncpp spdlog gtk-layer-shell howard-hinnant-date libxkbcommon catch2 ]

That's fair; I only just realised it wasn't working before (see the message to b38e6cbbb3a1e0c0a8ae995efe337deb19e5f8f5) because checkInputs only get added if doCheck is true.

The package doesn't compile by default at all because building the tests is enabled by default, which forces a hard requirement on catch2. I've added a new flag to the package to allow turning the tests off which also passes the necessary flag to meson.
