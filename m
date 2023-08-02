From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: make it compatible with bcachefs
Date: Wed, 02 Aug 2023 16:07:02 +0000
Message-ID: <243075.rc1282122474@nixpkgs.nixlore.dev>
In-Reply-To: <243075.rc1261428542@nixpkgs.nixlore.dev>
References: <243075@nixpkgs.nixlore.dev> <243075.rc1261428542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243075#discussion_r1282122474
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/bcachefs-compat.patch b/pkgs/os-specific/linux/zfs/bcachefs-compat.patch
> @@ -0,0 +1,16 @@
> [...]
> ++++ i/include/os/linux/spl/sys/kmem_cache.h
> +@@ -198,7 +198,11 @@ extern uint64_t spl_kmem_cache_entry_size(kmem_cache_t *cache);
> +     spl_kmem_cache_create(name, size, align, ctor, dtor, rclm, priv, vmp, fl)
> + #define	kmem_cache_set_move(skc, move)	spl_kmem_cache_set_move(skc, move)
> + #define	kmem_cache_destroy(skc)		spl_kmem_cache_destroy(skc)
> ++
> ++/* This is necessary to be compatible with bcachefs for example. */
> ++#undef  kmem_cache_alloc

https://github.com/openzfs/zfs/pull/15143
