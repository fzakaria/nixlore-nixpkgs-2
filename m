From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: Fix library path in libraries, fix ZFS mount options
Date: Thu, 26 May 2022 20:05:58 +0000
Message-ID: <172707.rc883031858@nixpkgs.nixlore.dev>
In-Reply-To: <172707.rc883029455@nixpkgs.nixlore.dev>
References: <172707@nixpkgs.nixlore.dev> <172707.rc883029455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172707#discussion_r883031858
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -107,6 +110,22 @@ let
>          copy_bin_and_libs $BIN
>        done
>  
> +
> +      # Filesystems using the "zfsutil" option do mount regardless of the
> +      # mount.zfs(8) helper, but it is required to ensure that ZFS properties
> +      # are used as mount options.

Of course.
