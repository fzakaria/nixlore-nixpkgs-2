From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Fri, 07 Jul 2023 03:56:53 +0000
Message-ID: <239389.rc1255217642@nixpkgs.nixlore.dev>
In-Reply-To: <239389.rc1240697682@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev> <239389.rc1240697682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#discussion_r1255217642
X-GitHub-Login: ilya-fedin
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

Ok, I think I've found where the variable is being reset. sddm uses Qt's QProcessEnvironment::insert(const [QProcessEnvironment](https://doc.qt.io/qt-5/qprocessenvironment.html#QProcessEnvironment) &e) API shadowing feature a lot (in other words, it inserts a list of variables into another one and if there are conflicts, the newly inserted ones silently get prioritized).

GreeterEnvironment option is being read in [HelperApp.cpp](https://github.com/sddm/sddm/blob/07631f2ef00a52d883d0fd47ff7d1e1a6bc6358f/src/helper/HelperApp.cpp#L170-L187). The array is then being shadowed by the result of pam_getenvlist in [PamBackend::openSession](https://github.com/sddm/sddm/blob/07631f2ef00a52d883d0fd47ff7d1e1a6bc6358f/src/helper/backend/PamBackend.cpp#L276) and by setclassenvironment calls in [Backend::openSession](https://github.com/sddm/sddm/blob/07631f2ef00a52d883d0fd47ff7d1e1a6bc6358f/src/helper/Backend.cpp#L82-L101).

My guess is QT_PLUGIN_PATH most likely gets overriden by pam_getenvlist as /etc/pam/environment contains QT_PLUGIN_PATH thanks to `environment.profileRelativeSessionVariables`.
