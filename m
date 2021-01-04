From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Mon, 04 Jan 2021 18:41:13 +0000
Message-ID: <100402.rc551495752@nixpkgs.nixlore.dev>
In-Reply-To: <100402.rc526317841@nixpkgs.nixlore.dev>
References: <100402@nixpkgs.nixlore.dev> <100402.rc526317841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100402#discussion_r551495752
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

Let's say I am a person using NixOS for the first time ever. I am probably overwhelmed about all the options and trying to get a system to work. If we put `nouveau` in the default drivers this newbie will not need to worry with drivers until it tries a game and it doesn't work (or work slowly), but at least the desktop will work (20 times slower than official drivers should still be sufficient to get good enough performance in desktop). So after sometime that they feel more confident with NixOS they can work to fix those issues.

If we don't it will maybe not have any desktop at all (exiting with a cryptic X11 error), or maybe it will work but very slowly (both KDE and GNOME expect at least basic 3D accel those days). So the user will get frustrated and decide that NixOS is not for them.
