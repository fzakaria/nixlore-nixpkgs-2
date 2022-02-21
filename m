From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Mon, 21 Feb 2022 23:28:12 +0000
Message-ID: <160972.rc811476530@nixpkgs.nixlore.dev>
In-Reply-To: <160972.rc811474880@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev> <160972.rc811474880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#discussion_r811476530
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -8,8 +8,16 @@
> [...]
> +, dbusSupport ? true
> +, trayEnabled ? dbusSupport
>  }:
>  
> +# sway's meson_options.txt does not include a "none" option for
> +# "sd-bus".  However if you choose "basu" and disable tray support, it
> +# will build without needing basu (neither at build time nor run time).
> +assert !systemdSupport && !dbusSupport -> !trayEnabled;

(even if it's either-or I still think `trayEnabled -> systemdSupport || dbusSupport` would be clearer)
