From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-progs: fix musl build
Date: Mon, 24 Jan 2022 21:01:44 +0000
Message-ID: <156602.rc791147910@nixpkgs.nixlore.dev>
In-Reply-To: <156602.patch.de07108f8e0c@nixpkgs.nixlore.dev>
References: <156602@nixpkgs.nixlore.dev> <156602.patch.de07108f8e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156602#discussion_r791147910
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
> @@ -31,12 +32,21 @@ stdenv.mkDerivation rec {
> [...]
>    enableParallelBuilding = true;
>  
> +  passthru.tests = {
> +    simple-filesystem = runCommand "btrfs-progs-create-fs" {} ''
> +      mkdir -p $out
> +      truncate -s110M $out/disc
> +      ${btrfsProgs}/bin/mkfs.btrfs $out/disc | tee $out/success
> +      ${btrfsProgs}/bin/fsck.btrfs $out/disc | tee $out/success

fsck.btrfs is a noop, see the manpage
better trying btrfs check maybe ?
