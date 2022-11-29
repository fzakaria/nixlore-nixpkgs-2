From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: fix darwin build
Date: Tue, 29 Nov 2022 01:56:34 +0000
Message-ID: <203535.rc1034224018@nixpkgs.nixlore.dev>
In-Reply-To: <203535.rc1034178588@nixpkgs.nixlore.dev>
References: <203535@nixpkgs.nixlore.dev> <203535.rc1034178588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203535#discussion_r1034224018
X-GitHub-Login: figsoda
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

are you sure that's the case? https://github.com/NixOS/nixpkgs/blob/a115bb9bd56831941be3776c8a94005867f316a7/pkgs/os-specific/linux/lvm2/common.nix#L168
the original reply also implies so https://github.com/NixOS/nixpkgs/pull/202437#discussion_r1033954636
