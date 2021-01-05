From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Tue, 05 Jan 2021 01:09:44 +0000
Message-ID: <100402.rc551660120@nixpkgs.nixlore.dev>
In-Reply-To: <100402.rc526317841@nixpkgs.nixlore.dev>
References: <100402@nixpkgs.nixlore.dev> <100402.rc526317841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100402#discussion_r551660120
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

> Do you still want me to add it?

I still see value (because in the worst case the user will have no video, but in the slightly better case the user will have video but no accel), but:

> We now refuse to run on machines with UEFI firmware (on Linux only, patches welcome for other OSes) since **it won't work in the general case and you probably have a kernel framebuffer driver running already**.
> All users are recommended to upgrade, ideally to a better video card and/or dri

So maybe we should add `fbdev` as fallback instead? I also found this article about Fedora changing the default: https://www.phoronix.com/scan.php?page=news_item&px=Fedora-VESA-FBDEV-Planning

But I don't know if they're setting `fbdev` or using something else.
