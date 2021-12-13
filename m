From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Meson: init at 0.60.2
Date: Mon, 13 Dec 2021 01:34:33 +0000
Message-ID: <150486.rc767364527@nixpkgs.nixlore.dev>
In-Reply-To: <150486.rc767347792@nixpkgs.nixlore.dev>
References: <150486@nixpkgs.nixlore.dev> <150486.rc767347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150486#discussion_r767364527
X-GitHub-Login: AndersonTorres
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

I changed the patch.
