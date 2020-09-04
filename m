From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Fri, 04 Sep 2020 17:36:00 +0000
Message-ID: <96005.rc483763645@nixpkgs.nixlore.dev>
In-Reply-To: <96005.rc483748303@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev> <96005.rc483748303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#discussion_r483763645
X-GitHub-Login: lopsided98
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

Re: lzma see https://github.com/NixOS/nixpkgs/pull/96005#discussion_r475123132
