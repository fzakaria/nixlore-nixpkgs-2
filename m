From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Mon, 04 Jan 2021 19:58:19 +0000
Message-ID: <100402.rc551535890@nixpkgs.nixlore.dev>
In-Reply-To: <100402.rc526317841@nixpkgs.nixlore.dev>
References: <100402@nixpkgs.nixlore.dev> <100402.rc526317841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100402#discussion_r551535890
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -248,11 +248,10 @@ in
>  
>        videoDrivers = mkOption {
>          type = types.listOf types.str;
> -        # !!! We'd like "nv" here, but it segfaults the X server.
> -        default = [ "radeon" "cirrus" "vesa" "modesetting" ];

Because cases like this may happen: https://github.com/NixOS/nixpkgs/pull/100402#issuecomment-711104497

> Considering that X.Org is in maintenance mode and just exists to support the transition to Wayland 

X.org will keep going for a long, long time.

> why are we wasting time, bandwidth, storage, supporting this kind of hardware?

I am sure that we waste much more bandwidth in other things than a vesa driver:

```
ls -lah /nix/store/jacs1rq2jwl5sxs8hws13rxls31llin6-xf86-video-vesa-2.4.0/lib/xorg/modules/drivers/vesa_drv.* 
-r-xr-xr-x 1 root root 980 dez 31  1969 /nix/store/jacs1rq2jwl5sxs8hws13rxls31llin6-xf86-video-vesa-2.4.0/lib/xorg/modules/drivers/vesa_drv.la
-r-xr-xr-x 1 root root 38K dez 31  1969 /nix/store/jacs1rq2jwl5sxs8hws13rxls31llin6-xf86-video-vesa-2.4.0/lib/xorg/modules/drivers/vesa_drv.so
```
