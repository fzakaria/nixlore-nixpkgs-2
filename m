From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Fri, 12 Nov 2021 21:25:20 +0000
Message-ID: <144779.rc748594428@nixpkgs.nixlore.dev>
In-Reply-To: <144779.patch.a1dac211ae28@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev> <144779.patch.a1dac211ae28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#discussion_r748594428
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/gir-fallback-path.patch b/pkgs/development/tools/build-managers/meson/gir-fallback-path.patch
> @@ -1,17 +1,24 @@
> [...]
>  +++ b/mesonbuild/modules/gnome.py
> -@@ -913,6 +913,14 @@ class GnomeModule(ExtensionModule):
> +@@ -922,6 +922,19 @@ class GnomeModule(ExtensionModule):
> +             raise MesonException('fatal_warnings keyword argument must be a boolean')
>           if fatal_warnings:
>               scan_command.append('--warn-error')
> - 
> -+        if len(set([girtarget.get_custom_install_dir() for girtarget in girtargets])) > 1:

Upstream added type hinting to the get_custom_install_dir function so now it is a optional type containing a tupple (str,bool). This change also changed the default/null case; previously the default return value would be [None] but now the default case is simple an empty list [].

If a python-guru knows how to handle a empty set within a list comprehension, we could certainly make this less verbose. Also if anyone has any preference on how the patch is written such as how the empty list check is done or anything like that, I'm all ears.
