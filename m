From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 13:01:14 +0000
Message-ID: <216245.rc2686321399@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc2681321122@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc2681321122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686321399
X-GitHub-Login: fufexan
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

Howdy does not expose a config override, either as a cli option or an env variable.

Doing this from meson would require a different patch which wouldn't make sense on other distros.

https://github.com/boltgolt/howdy/blob/d3ab99382f88f043d15f15c1450ab69433892a1c/howdy/src/meson.build#L55
The line above uses the `config_path` variable declared in the project root's `meson.build` to set the config path in [the headers](https://github.com/boltgolt/howdy/blob/d3ab99382f88f043d15f15c1450ab69433892a1c/howdy/src/pam/meson.build#L13).
https://github.com/boltgolt/howdy/blob/d3ab99382f88f043d15f15c1450ab69433892a1c/howdy/src/meson.build#L104-L107 also uses that variable.

I think the existing PR makes more sense, given all this.
