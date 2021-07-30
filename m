From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Initrd improvements
Date: Fri, 30 Jul 2021 09:57:35 +0000
Message-ID: <97145.rc679804342@nixpkgs.nixlore.dev>
In-Reply-To: <97145.rc679803647@nixpkgs.nixlore.dev>
References: <97145@nixpkgs.nixlore.dev> <97145.rc679803647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97145#discussion_r679804342
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd.sh b/pkgs/build-support/kernel/make-initrd.sh
> @@ -39,10 +39,13 @@ mkdir -p $out
> [...]
> -(cd root && find * -print0 | sort -z | cpio -o -H newc -R +0:+0 --reproducible --null | $compressor >> $out/initrd)
> +(cd root && find * .[^.*] -exec touch -h -d '@1' '{}' +)
> +(cd root && find * .[^.*] -print0 | sort -z | cpio -o -H newc -R +0:+0 --reproducible --null | eval -- $compress >> "$out/initrd")
>  
>  if [ -n "$makeUInitrd" ]; then
> -    mv $out/initrd $out/initrd.gz
> -    mkimage -A arm -O linux -T ramdisk -C gzip -d $out/initrd.gz $out/initrd
> +    mkimage -A $uInitrdArch -O linux -T ramdisk -C "$uInitrdCompression" -d $out/initrd"$extension" $out/initrd.img

`$out/initrd"$extension"` cannot exist because the initrd is written without extension?
