From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Mon, 21 Feb 2022 20:27:16 +0000
Message-ID: <160972.rc811411976@nixpkgs.nixlore.dev>
In-Reply-To: <160972.patch.2f60ccf7e354@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev> <160972.patch.2f60ccf7e354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#discussion_r811411976
X-GitHub-Login: primeos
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

Note: Not sure if that will be future proof but that doesn't mean that we cannot use that trick for now. I didn't change the source-code though (at least not yet). It would probably make sense to contact upstream regarding a `-Dsd-bus-provider=none` option or something similar (they might not like it though if they see it as a hard requirement - one should check first if this was already discussed).
