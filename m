From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpdk: 21.11 -> 22.03
Date: Sun, 08 May 2022 21:05:14 +0000
Message-ID: <171648.c1120486823@nixpkgs.nixlore.dev>
In-Reply-To: <171648@nixpkgs.nixlore.dev>
References: <171648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171648#issuecomment-1120486823
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `spdk` now failing to build for me, nixos x86_64:
> 
> ```
> builder for '/nix/store/9xkcqnqg3lkc2499bp2m1gg8a0zx78ya-spdk-21.10.drv' failed with exit code 2; last 10 log lines:
>   /nix/store/vzsqcldzq3y8cwj0mr8pbc6x9w1jmfj1-binutils-2.38/bin/ld.bfd: (.text+0x29c8c): undefined reference to `rte_dma_fp_objs'
>   /nix/store/vzsqcldzq3y8cwj0mr8pbc6x9w1jmfj1-binutils-2.38/bin/ld.bfd: (.text+0x29ce2): undefined reference to `rte_dma_fp_objs'
>   /nix/store/vzsqcldzq3y8cwj0mr8pbc6x9w1jmfj1-binutils-2.38/bin/ld.bfd: /nix/store/qjhb88y7a7cxb7g1fkc868saivrx7pna-dpdk-22.03/lib/librte_vhost.a(vhost_virtio_net.c.o): in function `rte_vhost_poll_enqueue_completed':
>   (.text.experimental+0x3db): undefined reference to `rte_dma_fp_objs'
>   /nix/store/vzsqcldzq3y8cwj0mr8pbc6x9w1jmfj1-binutils-2.38/bin/ld.bfd: /nix/store/qjhb88y7a7cxb7g1fkc868saivrx7pna-dpdk-22.03/lib/librte_vhost.a(vhost_virtio_net.c.o):(.text.experimental+0x5444): more undefined references to `rte_dma_fp_objs' follow
>   collect2: error: ld returned 1 exit status
>   make[3]: *** [/build/source/mk/spdk.app.mk:71: /build/source/build/examples/accel_perf] Error 1
>   make[2]: *** [/build/source/mk/spdk.subdirs.mk:44: perf] Error 2
>   make[1]: *** [/build/source/mk/spdk.subdirs.mk:44: accel] Error 2
>   make: *** [/build/source/mk/spdk.subdirs.mk:44: examples] Error 2
> ```
> 
> Might they need to be bumped together?

22.01 doesn't compile against this, either. We could maybe build that against the included submodule. Although that will presumably get this security fix later.
