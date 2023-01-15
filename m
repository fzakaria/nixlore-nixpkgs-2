From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gtk*: look for config files in /etc/
Date: Sun, 15 Jan 2023 10:39:02 +0000
Message-ID: <210824.rc1070555223@nixpkgs.nixlore.dev>
In-Reply-To: <210824@nixpkgs.nixlore.dev>
References: <210824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210824#discussion_r1070555223
X-GitHub-Login: jtojnar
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

Does GTK handle the absence of the config file gracefully? Otherwise the input method will be broken without `environment.etc."gtk-3.0/im-multipress.conf".source = "${pkgs.gtk3}/etc/gtk-3.0/im-multipress.conf";`. (Though I am not sure if the input method used by anyone.)
