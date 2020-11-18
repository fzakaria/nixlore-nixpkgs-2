From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Wed, 18 Nov 2020 18:17:55 +0000
Message-ID: <100402.rc526318677@nixpkgs.nixlore.dev>
In-Reply-To: <100402.patch.541566b878d5@nixpkgs.nixlore.dev>
References: <100402@nixpkgs.nixlore.dev> <100402.patch.541566b878d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100402#discussion_r526318677
X-GitHub-Login: Atemu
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
> +        default = [ "amdgpu" "modesetting" ];

Wouldn't amdgpu be selected by modesetting automatically? Doesn't hurt to explicitly prioritise it I guess.
