From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: fix darwin build
Date: Tue, 29 Nov 2022 05:20:33 +0000
Message-ID: <203535.rc1034310798@nixpkgs.nixlore.dev>
In-Reply-To: <203535.rc1034178588@nixpkgs.nixlore.dev>
References: <203535@nixpkgs.nixlore.dev> <203535.rc1034178588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203535#discussion_r1034310798
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -15,10 +15,10 @@ rec {
>        , iptables, e2fsprogs, xz, util-linux, xfsprogs, git
>        , procps, rootlesskit, slirp4netns, fuse-overlayfs, nixosTests
>        , clientOnly ? !stdenv.isLinux, symlinkJoin
> -      , withSystemd ? true, systemd
> -      , withBtrfs ? true, btrfs-progs
> +      , withSystemd ? stdenv.isLinux, systemd
> +      , withBtrfs ? stdenv.isLinux, btrfs-progs
>        , withLvm ? true, lvm2

It's in the build results for this PR as well:

* https://logs.nix.ci/?key=nixos/nixpkgs.203535&attempt_id=04a33842-6b3a-4250-a7bb-33533f3daf07

```
Cannot nix-instantiate `docker' because:
error: Package ‘lvm2-2.03.16’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911104/pkgs/os-specific/linux/lvm2/common.nix:167 is not supported on ‘aarch64-darwin’, refusing to evaluate.
```
