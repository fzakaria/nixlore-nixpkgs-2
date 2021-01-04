From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Mon, 04 Jan 2021 18:20:02 +0000
Message-ID: <100402.rc551485180@nixpkgs.nixlore.dev>
In-Reply-To: <100402.rc526317841@nixpkgs.nixlore.dev>
References: <100402@nixpkgs.nixlore.dev> <100402.rc526317841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100402#discussion_r551485180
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

But I am not asking for adding `nvidia` (I frankly hate this proprietary driver, there is so many issues and things broken), I am asking why you can't add `nouveau` for a better default user experience?

I mean, AFAIK (I may be wrong), if we have `nouveau` in this list and the user wants to use `nvidia`, they can simple set `xserver.videoDrivers = [ "nvidia" ]`.

And why adding `nouveau` it is because, again AFAIK, it offers basic 2D and 3D acceleration, sufficient for desktop usage. I don't think `modesetting` offers this for NVIDIA users (or that it even works at all), so this is why I think adding `nouveau` would be interesting.
