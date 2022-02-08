From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: update to flakes branch
Date: Tue, 08 Feb 2022 17:57:20 +0000
Message-ID: <94055.rc801912552@nixpkgs.nixlore.dev>
In-Reply-To: <94055.patch.92a6ad8626eb@nixpkgs.nixlore.dev>
References: <94055@nixpkgs.nixlore.dev> <94055.patch.92a6ad8626eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94055#discussion_r801912552
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/packagekit/default.nix b/pkgs/tools/package-management/packagekit/default.nix
> @@ -1,60 +1,92 @@
> [...]
> -  preAutoreconf = ''
> -    gtkdocize
> -    intltoolize
> +  postPatch = ''
> +    # HACK: we want packagekit to look in /etc for configs but install
> +    # those files in $out/etc ; we just override the runtime paths here
> +    substituteInPlace meson.build \
> +      --replace "conf.set_quoted('SYSCONFDIR', get_option('sysconfdir'))" "conf.set_quoted('SYSCONFDIR', '/etc')"

I would go the other way around. Pass `"--sysconfdir=/etc"` to `mesonFlags` and patch `install_dir: get_option('sysconfdir')` to `install_dir: get_option('prefix') / 'etc'` since that way we will immediately see when new config file is added.

Also the same for `localstatedir`.
