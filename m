From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-progs: fix musl build
Date: Mon, 24 Jan 2022 21:02:52 +0000
Message-ID: <156602.rc791148647@nixpkgs.nixlore.dev>
In-Reply-To: <156602.patch.de07108f8e0c@nixpkgs.nixlore.dev>
References: <156602@nixpkgs.nixlore.dev> <156602.patch.de07108f8e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156602#discussion_r791148647
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
> @@ -31,12 +32,21 @@ stdenv.mkDerivation rec {
> [...]
> +  makeFlags = lib.optionals stdenv.hostPlatform.isGnu [ "udevruledir=$(out)/lib/udev/rules.d" ];
>  
>    enableParallelBuilding = true;
>  
> +  passthru.tests = {
> +    simple-filesystem = runCommand "btrfs-progs-create-fs" {} ''
> +      mkdir -p $out
> +      truncate -s110M $out/disc

you should probably `set -o pipefail`
