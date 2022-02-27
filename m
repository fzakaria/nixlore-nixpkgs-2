From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bird: run service as non-root user, add test for reload
Date: Sun, 27 Feb 2022 08:25:51 +0000
Message-ID: <162056.rc815405209@nixpkgs.nixlore.dev>
In-Reply-To: <162056.patch.6e389e63678f@nixpkgs.nixlore.dev>
References: <162056@nixpkgs.nixlore.dev> <162056.patch.6e389e63678f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162056#discussion_r815405209
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
> @@ -4,6 +4,7 @@ let
>    inherit (lib) mkEnableOption mkIf mkOption optionalString types;
>  
>    cfg = config.services.bird2;
> +  caps = [ "CAP_NET_ADMIN" "CAP_NET_BIND_SERVICE" "CAP_NET_RAW" ];

According to https://bird.network.cz/?get_doc&v=20&f=bird-1.html#ss1.4, CAP_NET_* is enough for bird's operation, and CAP_NET_BROADCAST is unused as documented in https://man7.org/linux/man-pages/man7/capabilities.7.html. This also brings us in line with unit file from Arch Linux.
