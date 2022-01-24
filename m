From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-progs: fix musl build
Date: Mon, 24 Jan 2022 21:19:13 +0000
Message-ID: <156602.rc791158906@nixpkgs.nixlore.dev>
In-Reply-To: <156602.rc791148647@nixpkgs.nixlore.dev>
References: <156602@nixpkgs.nixlore.dev> <156602.rc791148647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156602#discussion_r791158906
X-GitHub-Login: kampka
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

I believer that is already set here by the generic builder: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L2
