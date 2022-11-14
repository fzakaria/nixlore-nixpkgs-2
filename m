From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generations-dir: Improve symlinking in `/boot`
Date: Mon, 14 Nov 2022 02:00:43 +0000
Message-ID: <198728.rc1021016620@nixpkgs.nixlore.dev>
In-Reply-To: <198728.rc1020103654@nixpkgs.nixlore.dev>
References: <198728@nixpkgs.nixlore.dev> <198728.rc1020103654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198728#discussion_r1021016620
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh b/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh
> @@ -51,36 +51,42 @@ addEntry() {
> [...]
>      local kernel=$(readlink -f $path/kernel)
>      local initrd=$(readlink -f $path/initrd)
> +    local relative=""
>  
>      if test -n "@copyKernels@"; then
>          copyToKernelsDir $kernel; kernel=$result
>          copyToKernelsDir $initrd; initrd=$result
> +        relative="r"

Cleaned this up.
