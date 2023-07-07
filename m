From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Fri, 07 Jul 2023 01:51:08 +0000
Message-ID: <239389.rc1255117396@nixpkgs.nixlore.dev>
In-Reply-To: <239389.rc1240697682@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev> <239389.rc1240697682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#discussion_r1255117396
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

Looks like those attrsets aren't really getting merged, that's what I have in those sections of the config file:
```
[General]
DisplayServer=wayland
GreeterEnvironment=QT_PLUGIN_PATH=/nix/store/hirgwasga62g8mc0id2qymcj55m4p9k9-layer-shell-qt-5.27.6/lib/qt-5.15.9/plugins,QT_WAYLAND_SHELL_INTEGRATION=layer-shell
InputMethod=
```
```
[Wayland]
CompositorCommand=/nix/store/4p28alhhhpgyw4aifhy3dq15qz6hwjp1-kwin-5.27.6/bin/kwin_wayland --no-global-shortcuts --no-lockscreen --locale1
```

No EnableHiDPI, no SessionDir, no {Halt,Reboot}Command, no Numlock, no DefaultSession
