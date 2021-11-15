From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [ceph-client] Install cephfs client tools as well
Date: Mon, 15 Nov 2021 09:31:51 +0000
Message-ID: <145641.rc749143659@nixpkgs.nixlore.dev>
In-Reply-To: <145641.rc748468362@nixpkgs.nixlore.dev>
References: <145641@nixpkgs.nixlore.dev> <145641.rc748468362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145641#discussion_r749143659
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -239,12 +239,14 @@ in rec {
> [...]
> +      meta = getMeta "Tools needed to mount Ceph's RADOS Block Devices/Cephfs";
>      } ''
> -      mkdir -p $out/{bin,etc,${sitePackages},share/bash-completion/completions}
> +      mkdir -p $out/{bin,sbin,etc,${sitePackages},share/bash-completion/completions}
>        cp -r ${ceph}/bin/{ceph,.ceph-wrapped,rados,rbd,rbdmap} $out/bin
>        cp -r ${ceph}/bin/ceph-{authtool,conf,dencoder,rbdnamer,syn} $out/bin
>        cp -r ${ceph}/bin/rbd-replay* $out/bin
> +      cp -r ${ceph}/sbin/mount.ceph $out/sbin

I'm not so sure. I looked into my nix store and saw other sbin files in sbin folders, so I used this pattern. Do superuser files also go in $out/bin ?
