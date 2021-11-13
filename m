From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Sat, 13 Nov 2021 06:00:46 +0000
Message-ID: <144779.rc748686853@nixpkgs.nixlore.dev>
In-Reply-To: <144779.rc748594428@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev> <144779.rc748594428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#discussion_r748686853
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

Thanks I forgot a clause could be added to the end of the list/set comprehension. I went with just `set(girtarget.get_custom_install_dir()[0] for girtarget in girtargets if girtarget.get_custom_install_dir())`.
