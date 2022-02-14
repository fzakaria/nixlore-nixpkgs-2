From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current GNOME ISO exceeds Hydra output limit on Hydra
Date: Mon, 14 Feb 2022 23:06:13 +0000
Message-ID: <159612.c1039662164@nixpkgs.nixlore.dev>
In-Reply-To: <159612@nixpkgs.nixlore.dev>
References: <159612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159612#issuecomment-1039662164
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* mesa-21.3.5-drivers has a bunch of large identical duplicate libraries in /nix/store/2gl456ql1g1pj9qwkgkpjajknc1j702h-mesa-21.3.5-drivers/lib/dri that are not symlinked or hard-linked.

  * crocus_dri.so = iris_dri.so = kms_swrast_dri.so = nouveau_dri.so = r300_dri.so = r600_dri.so = radeonsi_dri.so = swrast_dri.so = virtio_gpu_dri.so = vmwgfx_dri.so: 29 MB each
  * i830_dri.so = i915_dri.so = i965_dri.so = nouveau_vieux_dri.so = r200_dri.so = radeon_dri.so: 19 MB each
  * nouveau_drv_video.so = r600_drv_video.so = radeonsi_drv_video.so: 15 MB each

  Symlinking would save some 381 MB (though maybe SquashFS already does its own deduplication?).

  #160267
