From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Thu, 04 Jul 2024 21:10:47 +0000
Message-ID: <129442.c2209566106@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-2209566106
X-GitHub-Login: breakds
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
> 1. Use `environment.sessionVariables` to export `GTK_IM_MODULE`, `QT_IM_MODULE`, `XMODIFIERS` because Wayland session doesn't read `set-environment`
> 2. Export `NIX_PROFILES`, `NIX_USER_PROFILE_DIRS`, and other Nix basic variables in `pam-environment`

Saved my day! Thanks!
