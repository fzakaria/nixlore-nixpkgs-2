From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Fri, 04 Sep 2020 17:00:14 +0000
Message-ID: <96005.rc483748303@nixpkgs.nixlore.dev>
In-Reply-To: <96005.patch.bd01069b0ed4@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev> <96005.patch.bd01069b0ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#discussion_r483748303
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -510,13 +512,18 @@ in
>      };
>  
>      boot.initrd.compressor = mkOption {
> -      internal = true;
> -      default = "gzip -9n";
> -      type = types.str;
> +      default = "gzip";
> +      type = types.enum [ "cat" "gzip" "bzip2" "xz" "lz4" "lzop" "zstd" ];

I'm not all that keen on limiting the options like this, nor on then having to special-case cat elsewhere — e.g. `lzma` is missing here, as well as parallel implementations of some of the algorithms like `pigz` and `pixz`; and the kernel might grow new compression algorithm support. Duplicating that information here isn't ideal.
