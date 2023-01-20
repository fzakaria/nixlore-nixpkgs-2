From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gtk*: look for config files in /etc/
Date: Fri, 20 Jan 2023 19:36:56 +0000
Message-ID: <210824.rc1082973106@nixpkgs.nixlore.dev>
In-Reply-To: <210824.rc1070555223@nixpkgs.nixlore.dev>
References: <210824@nixpkgs.nixlore.dev> <210824.rc1070555223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210824#discussion_r1082973106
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

But the file will not exist in `/etc` unless user explicitly creates it, which most people won’t, thus breaking the input method for them. And I am not really convinced it makes sense to to edit the input method description in the first place.
