From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Thu, 09 Mar 2023 03:03:18 +0000
Message-ID: <215905.rc1130345107@nixpkgs.nixlore.dev>
In-Reply-To: <215905.patch.8fe2a3cacddb@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev> <215905.patch.8fe2a3cacddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#discussion_r1130345107
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -68,6 +68,7 @@ let
>            ++ lib.optional (cfg.enableGnomeExtensions or false) gnome-browser-connector
>            ++ lib.optional (cfg.enableUgetIntegrator or false) uget-integrator
>            ++ lib.optional (cfg.enablePlasmaBrowserIntegration or false) plasma5Packages.plasma-browser-integration
> +          ++ lib.optional (cfg.enableFirefoxPwa or false) firefoxpwa.unwrapped

Hi, I tried your PR and it works great! After a few tweaks though: the Firefox addon was stuck at the "download runtime" step, so I had to ```cp -Lr ${pkgs.firefox}/lib/firefox ~/.local/share/firefoxpwa/runtime```. Then I also have some write permissions issues with ```./_autoconfig.cfg``` and ```./defaults/pref/autoconfig.js``` at each launch of a PWA. So do you think there would be a fix for this in order to maybe not have to manually copy paths from Nix Store? Thanks!
