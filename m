From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: init erofs
Date: Thu, 11 May 2023 15:33:04 +0000
Message-ID: <231283.rc1191360877@nixpkgs.nixlore.dev>
In-Reply-To: <231283.rc1191233930@nixpkgs.nixlore.dev>
References: <231283@nixpkgs.nixlore.dev> <231283.rc1191233930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231283#discussion_r1191360877
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -319,7 +319,12 @@ checkFS() {
>  
>      echo "checking $device..."
>  
> -    fsck -V -a "$device"
> +    if [ "$fsType" = erofs ]; then
> +        # fsck.erofs does not support the same arguments as the "generic" fsck

can we use it as a unprivileged user?
