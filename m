From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: enable wayland support
Date: Wed, 26 Jul 2023 14:01:09 +0000
Message-ID: <245458.rc1275004983@nixpkgs.nixlore.dev>
In-Reply-To: <245458.rc1274417418@nixpkgs.nixlore.dev>
References: <245458@nixpkgs.nixlore.dev> <245458.rc1274417418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245458#discussion_r1275004983
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
> @@ -126,7 +126,7 @@ in stdenv.mkDerivation {
>      # Fix xkeyboard config path for Qt
>      "--set QT_XKB_CONFIG_ROOT ${xkeyboard_config}/share/X11/xkb"
>      # wayland isn't supported
> -    "--set QT_QPA_PLATFORM xcb"
> +    "--set QT_QPA_PLATFORM wayland;xcb"

ok, here it is:https://github.com/qt/qtbase/blob/35d0f012ee9b95e8cf3563a41d710ff3c023d841/src/gui/kernel/qguiapplication.cpp#L1218
