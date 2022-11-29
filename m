From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: fix darwin build
Date: Tue, 29 Nov 2022 08:53:03 +0000
Message-ID: <203535.rc1034460276@nixpkgs.nixlore.dev>
In-Reply-To: <203535.rc1034178588@nixpkgs.nixlore.dev>
References: <203535@nixpkgs.nixlore.dev> <203535.rc1034178588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203535#discussion_r1034460276
X-GitHub-Login: deejayem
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

With or without the changes from this PR, I get `error: Package ‘lvm2-2.03.16’ in /nix/store/schx4dxph7ig4xflaqzx3wpqbl75js4y-nixpkgs/nixpkgs/pkgs/os-specific/linux/lvm2/common.nix:167 is not supported on ‘x86_64-darwin’, refusing to evaluate.` trying to build docker on darwin.

With the extra change suggested by figsoda, it builds successfully.
