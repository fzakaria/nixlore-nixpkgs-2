From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl: fix reproducibility issue
Date: Sun, 07 May 2023 19:16:02 +0000
Message-ID: <230429.rc1186901290@nixpkgs.nixlore.dev>
In-Reply-To: <230429.rc1186848204@nixpkgs.nixlore.dev>
References: <230429@nixpkgs.nixlore.dev> <230429.rc1186848204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230429#discussion_r1186901290
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gegl/reproducibility_fix.patch b/pkgs/development/libraries/gegl/reproducibility_fix.patch
> @@ -0,0 +1,26 @@
> [...]
> +   g_object_class_install_property (gobject_class, PROP_TILE_CACHE_SIZE,
> +                                    g_param_spec_uint64 ("tile-cache-size",
> +@@ -380,7 +374,7 @@
> +                                                      "Number of threads",
> +                                                      "Number of concurrent evaluation threads",
> +                                                      0, GEGL_MAX_THREADS,
> +-                                                     _gegl_threads,
> ++                                                     1,

Actually, I looked at the [GLib source code](https://gitlab.gnome.org/GNOME/glib/-/blob/de2ff264540b892a7eac26805010cf27fbb28a39/gobject/gobject.c#L2155) and for `construct` properties (which `threads` is) the `ParamSpec` default value is actually used. So this is still not good enough.
