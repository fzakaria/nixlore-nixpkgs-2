From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Mon, 04 Jan 2021 19:08:40 +0000
Message-ID: <100402.rc551510010@nixpkgs.nixlore.dev>
In-Reply-To: <100402.rc526317841@nixpkgs.nixlore.dev>
References: <100402@nixpkgs.nixlore.dev> <100402.rc526317841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100402#discussion_r551510010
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

`vesa` is for the cases when you're using a very obscure GPU with no support at all. It should work with those S3, Cirrus, Matrox, Trident, maybe even some ARM GPUs :thinking: ?

I think it basically works with everything that offers a VESA standard display.
