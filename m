From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 12 Jan 2026 08:48:10 +0000
Message-ID: <216245.rc2681321122@nixpkgs.nixlore.dev>
In-Reply-To: <216245.r3649619690@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.r3649619690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2681321122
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

Why is it so necessary to not installing this config file? I understand the existence of the module makes it not needed at all, but are you sure it is worth maintaining a patch?
