From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Thu, 24 Nov 2022 09:32:43 +0000
Message-ID: <129442.c1326185815@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-1326185815
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>     environment.sessionVariables = {
>       NIX_PROFILES =
>         "${concatStringsSep " " (reverseList config.environment.profiles)}";
>       GTK_IM_MODULE = "fcitx";
>       QT_IM_MODULE = "fcitx";
>       XMODIFIERS = "@im=fcitx";
>     };
> ```
> 
> This works great for me!
> 
>     1. Use `environment.sessionVariables` to export `GTK_IM_MODULE`, `QT_IM_MODULE`, `XMODIFIERS` because Wayland session doesn't read `set-environment`
> 
>     2. Export `NIX_PROFILES`, `NIX_USER_PROFILE_DIRS`, and other Nix basic variables in `pam-environment`

I just hit this problem myself after switching to Wayland on KDE Plasma. Thanks for this snippet! Until a proper solution for Wayland is developed, I will be using this configuration workaround.
