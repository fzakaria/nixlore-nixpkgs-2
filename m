From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dae: add configFile option
Date: Wed, 30 Aug 2023 10:36:45 +0000
Message-ID: <251161.rc1310061816@nixpkgs.nixlore.dev>
In-Reply-To: <251161.patch.3469c234d561@nixpkgs.nixlore.dev>
References: <251161@nixpkgs.nixlore.dev> <251161.patch.3469c234d561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251161#discussion_r1310061816
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
> @@ -9,12 +9,24 @@ in
> [...]
>      };
>    };
>  
>    config = lib.mkIf config.services.dae.enable {
>      networking.firewall.allowedTCPPorts = [ 12345 ];
>      networking.firewall.allowedUDPPorts = [ 12345 ];
> +    environment.etc."dae/config.dae" = {
> +      mode = "0600";

Will `0400` be better?
