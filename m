From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl: fix reproducibility issue
Date: Sun, 07 May 2023 19:40:28 +0000
Message-ID: <230429.rc1186904265@nixpkgs.nixlore.dev>
In-Reply-To: <230429.rc1186848270@nixpkgs.nixlore.dev>
References: <230429@nixpkgs.nixlore.dev> <230429.rc1186848270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230429#discussion_r1186904265
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gegl/reproducibility_fix.patch b/pkgs/development/libraries/gegl/reproducibility_fix.patch
> @@ -0,0 +1,26 @@
> [...]
> +-    default_tile_cache_size = mem_total;
> +-    if (default_tile_cache_size > mem_available)
> +-    {
> +-      default_tile_cache_size = mem_available;
> +-    }
> +-    if (default_tile_cache_size < mem_min)
> +-      default_tile_cache_size = mem_min;
> ++    default_tile_cache_size = 1024 * 1024 * 1024;

Actually, it looks like this is just initialized from `GeglBufferConfig` so all of this work is for nothing and it probably gets always initialized to `512 * 1024 * 1024`:

- https://gitlab.gnome.org/GNOME/gegl/-/blob/401c6d30b82e557dc3d8fa12979d3b0ecb6a0463/gegl/gegl-config.c#L436-438
- https://gitlab.gnome.org/GNOME/gegl/-/blob/401c6d30b82e557dc3d8fa12979d3b0ecb6a0463/gegl/buffer/gegl-buffer-config.c#L166
