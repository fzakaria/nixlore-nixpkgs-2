From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.ena: bump 2.8.9 -> 2.9.1, set priority.
Date: Thu, 21 Sep 2023 05:09:14 +0000
Message-ID: <255995.rc1332464057@nixpkgs.nixlore.dev>
In-Reply-To: <255995.rc1329582369@nixpkgs.nixlore.dev>
References: <255995@nixpkgs.nixlore.dev> <255995.rc1329582369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255995#discussion_r1332464057
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
> @@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl2Only;
>      maintainers = with maintainers; [ eelco sielicki ];
>      platforms = platforms.linux;
> +    priority = -1;

forgot the other line that's a part of this, whoops

```
$ find /nix/store/milx8ikc3qh841f56l669ndqycidf0dz-ena-2.9.1-6.4.11 | grep '/ena.ko' | cut -d'-' -f2-
ena-2.9.1-6.4.11/lib/modules/6.4.11/misc/ena.ko.xz
$ find /nix/store/6zfnb5w30jy06qx6w0hr9zyr7rwzalz6-linux-6.4.11/    | grep '/ena.ko' | cut -d'-' -f2-
linux-6.4.11/lib/modules/6.4.11/kernel/drivers/net/ethernet/amazon/ena/ena.ko.xz
```

The idea is to make it intentionally collide with the ko that (potentially) is provided by the kernel, then set an aggressive priority so that the out of tree module is preferred.

amended the commit to fix the behavior:

```
$ find /nix/store/c51h1j864cp1ddhp144dd2smxw4vyv6d-ena-2.9.1-6.4.11 | grep '/ena.ko' | cut -d'-' -f2-
ena-2.9.1-6.4.11/lib/modules/6.4.11/kernel/drivers/net/ethernet/amazon/ena/ena.ko.xz
```
