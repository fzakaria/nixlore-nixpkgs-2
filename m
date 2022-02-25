From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_buildFHSUserEnv{Chroot,Bubblewrap}:_link_gsetti?= =?utf-8?q?ngs-schemas_to_the_FHS=E2=80=A6?=
Date: Fri, 25 Feb 2022 08:42:45 +0000
Message-ID: <161739.rc814576042@nixpkgs.nixlore.dev>
In-Reply-To: <161739.patch.3e7e6ab84a5a@nixpkgs.nixlore.dev>
References: <161739@nixpkgs.nixlore.dev> <161739.patch.3e7e6ab84a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161739#discussion_r814576042
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
> @@ -93,6 +93,28 @@ let
> [...]
> +          if [[ -L $out/share/glib-2.0 ]]; then
> +              ln -s $(readlink $out/share/glib-2.0) $out/share/glib-2.0.old
> +              rm -rf $out/share/glib-2.0
> +              mkdir -p $out/share/glib-2.0/schemas
> +          fi
> +
> +          # symlink any schema files or overrides to the standard schema directory
> +          ln -fs $out/share/glib-2.0.old/schemas/*.xml $out/share/glib-2.0/schemas

If `$out/share/glib-2.0` is not a symlink, `$out/share/glib-2.0.old` won't exist and this command either fails (if `nullopt` is unset) or creates a symlink to `$out/share/glib-2.0/schemas` in the current directory (with `nullopt` set).
