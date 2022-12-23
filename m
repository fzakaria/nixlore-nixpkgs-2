From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-disk-image: documentation, UEFI variables recording, improved determinism
Date: Fri, 23 Dec 2022 15:52:38 +0000
Message-ID: <207038.rc1056438322@nixpkgs.nixlore.dev>
In-Reply-To: <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
References: <207038@nixpkgs.nixlore.dev> <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207038#discussion_r1056438322
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -368,20 +425,35 @@ let format' = format; in let
> [...]
>  
>        rootDisk=${if partitionTableType != "none" then "/dev/vda${rootPartition}" else "/dev/vda"}
>  
> -      # Some tools assume these exist
> -      ln -s vda /dev/xvda
> -      ln -s vda /dev/sda
> +      # It is necessary to set root filesystem unique identifier in advance, otherwise
> +      # bootloader might get the wrong one and failed to boot.

```suggestion
      # bootloader might get the wrong one and fail to boot.
```
