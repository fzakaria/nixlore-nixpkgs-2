From: "PetarKirov" <PetarKirov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/manual: document kernel backporting policy and implications of it
Date: Tue, 06 Dec 2022 15:47:20 +0000
Message-ID: <204780.rc1041144668@nixpkgs.nixlore.dev>
In-Reply-To: <204780.rc1041140275@nixpkgs.nixlore.dev>
References: <204780@nixpkgs.nixlore.dev> <204780.rc1041140275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204780#discussion_r1041144668
X-GitHub-Login: PetarKirov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
> @@ -138,3 +148,23 @@ $ cd linux-*
> [...]
> +
> +It's a common issue that the latest stable version of ZFS doesn't support the latest
> +available Linux kernel. It's possible to pin the system to the latest available kernel
> +version *that is supported by ZFS* like this:
> +
> +```nix
> +{
> +  boot.kernelPackages = pkgs.zfs.latestCompatibleLinuxPackages;

Ideally, this behavior would actually be integrated in `latestCompatibleLinuxPackages`, while previous meaning could be kept under a compatibility alias and documented that is only meant for use by advanced users.
