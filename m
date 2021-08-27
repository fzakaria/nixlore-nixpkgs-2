From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epmd: add ipv6 assert
Date: Fri, 27 Aug 2021 07:38:28 +0000
Message-ID: <135867.rc697222150@nixpkgs.nixlore.dev>
In-Reply-To: <135867.patch.490f5258257c@nixpkgs.nixlore.dev>
References: <135867@nixpkgs.nixlore.dev> <135867.patch.490f5258257c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135867#discussion_r697222150
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/epmd.nix b/nixos/modules/services/networking/epmd.nix
> @@ -4,9 +4,8 @@ with lib;
>  
>  let
>    cfg = config.services.epmd;
> -
>  in
> -
> +assert lib.assertMsg (config.networking.enableIPv6 || cfg.listenStream != null) "epmd listens by default on ipv6, enable ipv6 or change config.services.epmd.listenStream";

This should got to `config.assertions`. `rg 'assertions ='` for examples
