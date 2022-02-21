From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Mon, 21 Feb 2022 22:08:47 +0000
Message-ID: <160972.rc811451673@nixpkgs.nixlore.dev>
In-Reply-To: <160972.rc811411976@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev> <160972.rc811411976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#discussion_r811451673
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -8,8 +8,16 @@
> [...]
> +, systemdSupport ? stdenv.isLinux
> +, dbusSupport ? true
> +, trayEnabled ? dbusSupport
>  }:
>  
> +# sway's meson_options.txt does not include a "none" option for
> +# "sd-bus".  However if you choose "basu" and disable tray support, it
> +# will build without needing basu (neither at build time nor run time).

Done: https://github.com/swaywm/sway/issues/6843
