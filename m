From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipath-tools: fix the service path to multipathd
Date: Fri, 12 Mar 2021 01:44:50 +0000
Message-ID: <115960.rc592852774@nixpkgs.nixlore.dev>
In-Reply-To: <115960.rc592772019@nixpkgs.nixlore.dev>
References: <115960@nixpkgs.nixlore.dev> <115960.rc592772019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115960#discussion_r592852774
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/multipath-tools/default.nix b/pkgs/os-specific/linux/multipath-tools/default.nix
> @@ -16,7 +16,13 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postPatch = ''
> -    substituteInPlace libmultipath/Makefile --replace /usr/include/libdevmapper.h ${lib.getDev lvm2}/include/libdevmapper.h
> +    substituteInPlace libmultipath/Makefile \
> +      --replace /usr/include/libdevmapper.h ${lib.getDev lvm2}/include/libdevmapper.h
> +
> +    substituteInPlace multipathd/multipathd.service \
> +      --replace /sbin/modprobe ${lib.getBin kmod}/sbin/modprobe \

We're both right!

```
$ which kmod 
/nix/store/38gy8j3x4dyfgjmsvwfdb1c2k497s4qz-kmod-27/bin/kmod

$ /nix/store/38gy8j3x4dyfgjmsvwfdb1c2k497s4qz-kmod-27/
bin/     include/ lib/     sbin/    share/   

$ /nix/store/38gy8j3x4dyfgjmsvwfdb1c2k497s4qz-kmod-27/sbin/
depmod    insmod    kmod      lsmod     modinfo   modprobe  rmmod     
```


https://github.com/NixOS/nixpkgs/blob/802cc885e4020eecf3e282be02dd8307d2726352/pkgs/os-specific/linux/systemd/default.nix#L425-L431
