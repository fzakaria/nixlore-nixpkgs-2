From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Sat, 01 Jul 2023 09:58:27 +0000
Message-ID: <239389.rc1248747439@nixpkgs.nixlore.dev>
In-Reply-To: <239389.rc1240697682@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev> <239389.rc1240697682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#discussion_r1248747439
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
> @@ -69,6 +69,13 @@ let
>        Session = autoLoginSessionName;
>        Relogin = cfg.autoLogin.relogin;
>      };
> +  } // lib.optionalAttrs cfg.enableKwinWayland {
> +    General = {
> +      GreeterEnvironment = "QT_PLUGIN_PATH=${pkgs.plasma5Packages.layer-shell-qt}/${pkgs.plasma5Packages.qtbase.qtPluginPrefix},QT_WAYLAND_SHELL_INTEGRATION=layer-shell";

If someone is interested in the link: https://invent.kde.org/plasma/plasma-workspace/-/blob/master/sddm-wayland-session/plasma-wayland.conf . But I also never got that working (when the version was not released) due the error I posted below
