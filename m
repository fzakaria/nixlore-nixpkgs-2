From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gtk*: look for config files in /etc/
Date: Fri, 20 Jan 2023 23:42:55 +0000
Message-ID: <210824.rc1083141850@nixpkgs.nixlore.dev>
In-Reply-To: <210824.rc1070555223@nixpkgs.nixlore.dev>
References: <210824@nixpkgs.nixlore.dev> <210824.rc1070555223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210824#discussion_r1083141850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/patches/3.0-sysconfdir_install.patch b/pkgs/development/libraries/gtk/patches/3.0-sysconfdir_install.patch
> @@ -0,0 +1,45 @@
> [...]
> + gtk_schemasdir = join_paths(gtk_datadir, 'glib-2.0/schemas')
> + gtk_appdatadir = join_paths(gtk_datadir, 'metainfo')
> +@@ -751,7 +756,7 @@ immodules = [
> +   [ 'ipa', files([ immodule_srcdir + 'imipa.c' ]) ],
> +   [ 'multipress', files( [ immodule_srcdir + 'gtkimcontextmultipress.c', immodule_srcdir + 'immultipress.c' ]), true,
> +                     ['-DMULTIPRESS_LOCALEDIR="@0@"'.format(gtk_mplocaledir),
> +-                     '-DMULTIPRESS_CONFDIR="@0@/gtk-3.0"'.format(gtk_sysconfdir)] ],
> ++                     '-DMULTIPRESS_CONFDIR="@0@/gtk-3.0"'.format(gtk_sysconfdir_install)] ],

It is not installing into ``/etc`` but ``$out/etc``.

```
 ➜ strings result/lib/gtk-3.0/3.0.0/immodules/im-multipress.so | rg im-multipress.conf
/nix/store/nbigklvq9nimb9azglq76zyhkwlyhdik-gtk+3-3.24.35/etc/gtk-3.0/im-multipress.conf
```
