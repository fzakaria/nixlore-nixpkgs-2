From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 12:46:18 +0000
Message-ID: <216245.rc2686269775@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc2681321122@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc2681321122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686269775
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/dont-install-config.patch b/pkgs/by-name/ho/howdy/dont-install-config.patch
> @@ -0,0 +1,16 @@
> [...]
> +     rename: 'howdy',
> + )
> + 
> +-fs = import('fs')
> +-if not fs.exists(config_path)
> +-    install_data('config.ini', install_dir: confdir, install_mode: 'rwxr--r--', install_tag: 'config')
> +-endif
> +-

> We change the meson variable `config_dir` to point to `/etc/howdy` so that howdy can find the config we generate. But meson tries to install the file there if it does not already exist (and should not exist on a builder). Therefore the build fails, due to the builder either not containing the path or having /etc read-only.
> 
> I haven't checked closely whether the last sentence is true, but at least the build fails. I'll check again soon.

Do you think it might be possible to set the `config_dir` to point to `$out/etc/howdy`, and then when calling the executable in the systemd service, you can specify manually the config directory `/etc/howdy`?
