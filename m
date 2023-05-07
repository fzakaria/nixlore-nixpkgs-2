From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl: fix reproducibility issue
Date: Sun, 07 May 2023 21:08:16 +0000
Message-ID: <230429.rc1186914325@nixpkgs.nixlore.dev>
In-Reply-To: <230429.rc1186848270@nixpkgs.nixlore.dev>
References: <230429@nixpkgs.nixlore.dev> <230429.rc1186848270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230429#discussion_r1186914325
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

If it is not compiled into the typelib, that might work. Though I still think using a fixed value in the `ParamSpec` and then initializing it to the correct value in `gegl_config_init` function might be more upstreamable.
