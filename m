From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5-packages.nix: consistently make all libraries with same qt5 version
Date: Sat, 12 Dec 2020 22:20:27 +0000
Message-ID: <102168.rc541791824@nixpkgs.nixlore.dev>
In-Reply-To: <102168.patch.b209617ff0a8@nixpkgs.nixlore.dev>
References: <102168@nixpkgs.nixlore.dev> <102168.patch.b209617ff0a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102168#discussion_r541791824
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -76,7 +76,7 @@ let
>            ++ lib.optional (cfg.enableTridactylNative or false) tridactyl-native
>            ++ lib.optional (cfg.enableGnomeExtensions or false) chrome-gnome-shell
>            ++ lib.optional (cfg.enableUgetIntegrator or false) uget-integrator
> -          ++ lib.optional (cfg.enablePlasmaBrowserIntegration or false) plasma5.plasma-browser-integration
> +          ++ lib.optional (cfg.enablePlasmaBrowserIntegration or false) plasma5Packages.plasma-browser-integration

This isn't directly related to this pull request, but would it be better to import `plasma-browser-integration` directly, and `inherit` it from `plasma5Packages` in `all-packages.nix`?
