From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl: fix reproducibility issue
Date: Sun, 07 May 2023 14:34:54 +0000
Message-ID: <230429.rc1186864377@nixpkgs.nixlore.dev>
In-Reply-To: <230429.rc1186848204@nixpkgs.nixlore.dev>
References: <230429@nixpkgs.nixlore.dev> <230429.rc1186848204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230429#discussion_r1186864377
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

After discussing on `#gtk` channel, it is probably fine: https://matrix.to/#/!aUhETchlgthwWVQzhi:matrix.org/$16834682892339QAddp:libera.chat?via=gnome.org&via=matrix.org&via=libera.chat
