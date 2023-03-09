From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 09 Mar 2023 09:31:02 +0000
Message-ID: <216245.rc1130714427@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1130714427
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/howdy/default.nix b/pkgs/applications/system/howdy/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  nativeBuildInputs = [ bzip2 installShellFiles meson ninja pkg-config ];
> +  buildInputs = [ data.py fmt gettext inih libevdev pam ];
> +
> +  # build howdy_pam
> +  preConfigure = ''
> +    cd howdy/src/pam
> +    export DESTDIR=$out

Using `DESTDIR` is yucky, see https://github.com/NixOS/nixpkgs/issues/65718.
Here it appears to be used as a workaround for a [hardcoded `/lib` as an installation path](https://github.com/boltgolt/howdy/blob/30728a6d3634479c24ffd4e094c34a30bbb43058/howdy/src/pam/meson.build#L22). That should really be fixed upstream but in the meanwhile, could you add a comment with explanation?
