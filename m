From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl: fix reproducibility issue
Date: Sun, 07 May 2023 09:40:44 +0000
Message-ID: <230429.rc1186818695@nixpkgs.nixlore.dev>
In-Reply-To: <230429.patch.9b726e9ceedd@nixpkgs.nixlore.dev>
References: <230429@nixpkgs.nixlore.dev> <230429.patch.9b726e9ceedd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230429#discussion_r1186818695
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gegl/reproducibility_fix.patch b/pkgs/development/libraries/gegl/reproducibility_fix.patch
> @@ -0,0 +1,26 @@
> [...]
> +
> +   g_object_class_install_property (gobject_class, PROP_TILE_CACHE_SIZE,
> +                                    g_param_spec_uint64 ("tile-cache-size",
> +@@ -373,7 +367,7 @@
> +                                                         G_PARAM_READWRITE |
> +                                                         G_PARAM_STATIC_STRINGS));
> +
> +-  _gegl_threads = g_get_num_processors ();

I am not sure removing this is a good thing for runtime performance. Perhaps we could only do it when generating the GIR file – the `default-value` there is for documentation purposes only, IIRC.
