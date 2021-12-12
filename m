From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Meson: init at 0.60.2
Date: Sun, 12 Dec 2021 23:54:54 +0000
Message-ID: <150486.rc767347792@nixpkgs.nixlore.dev>
In-Reply-To: <150486.patch.fac4c247ca3f@nixpkgs.nixlore.dev>
References: <150486@nixpkgs.nixlore.dev> <150486.patch.fac4c247ca3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150486#discussion_r767347792
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/0.60/gir-fallback-path.patch b/pkgs/development/tools/build-managers/meson/0.60/gir-fallback-path.patch
> @@ -0,0 +1,18 @@
> +diff -Naur meson-0.60.2-old/mesonbuild/modules/gnome.py meson-0.60.2-new/mesonbuild/modules/gnome.py
> +--- meson-0.60.2-old/mesonbuild/modules/gnome.py	2021-11-02 17:00:40.000000000 -0300
> ++++ meson-0.60.2-new/mesonbuild/modules/gnome.py	2021-12-12 19:10:58.205198176 -0300
> +@@ -923,6 +923,14 @@
> +         if fatal_warnings:
> +             scan_command.append('--warn-error')
> + 
> ++        if len(set([girtarget.get_custom_install_dir()[0] for girtarget in girtargets])) > 1:

This can try to access an empty list, see https://github.com/NixOS/nixpkgs/pull/144779#discussion_r748594428
