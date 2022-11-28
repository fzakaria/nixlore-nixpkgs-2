From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker: add overrides options back
Date: Mon, 28 Nov 2022 19:15:03 +0000
Message-ID: <202437.rc1033954636@nixpkgs.nixlore.dev>
In-Reply-To: <202437.rc1033953455@nixpkgs.nixlore.dev>
References: <202437@nixpkgs.nixlore.dev> <202437.rc1033953455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202437#discussion_r1033954636
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -13,11 +11,14 @@ rec {
> [...]
> -      , nixosTests
> +      , sqlite, iproute2, docker-buildx, docker-compose
> +      , iptables, e2fsprogs, xz, util-linux, xfsprogs, git
> +      , procps, rootlesskit, slirp4netns, fuse-overlayfs, nixosTests
>        , clientOnly ? !stdenv.isLinux, symlinkJoin
> +      , withSystemd ? true, systemd
> +      , withBtrfs ? true, btrfs-progs
> +      , withLvm ? true, lvm2

Same applies to `withSystemd`, `withBtrfs` and `withSeccomp`.
