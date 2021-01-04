From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Mon, 04 Jan 2021 19:27:45 +0000
Message-ID: <100402.rc551519828@nixpkgs.nixlore.dev>
In-Reply-To: <100402.rc526317841@nixpkgs.nixlore.dev>
References: <100402@nixpkgs.nixlore.dev> <100402.rc526317841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100402#discussion_r551519828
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

It this really true? Because I use the old default (`default = [ "radeon" "cirrus" "vesa" "modesetting" ];`) and my driver is correctly set as `modesetting`.

Are there any user reports of this issue? If yes, I think it is ok to not add `vesa`, but I found it strange since it works for me.
