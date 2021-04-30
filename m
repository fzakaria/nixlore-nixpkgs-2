From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard module: generatePrivateKeyFile: Fix chmod security race
Date: Fri, 30 Apr 2021 17:11:45 +0000
Message-ID: <121294.rc624034220@nixpkgs.nixlore.dev>
In-Reply-To: <121294.rc624032242@nixpkgs.nixlore.dev>
References: <121294@nixpkgs.nixlore.dev> <121294.rc624032242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121294#discussion_r624034220
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -246,12 +246,15 @@ let
>          };
>  
>          script = ''
> -          mkdir --mode 0644 -p "${dirOf values.privateKeyFile}"
> +          set -e

Yes, but who knows if it will stay that way forever; thus especially for the more sensitive stuff, it may be good to be explicit.

(Also evidently a ton of shell users don't know about `set -e`, that it's off by default, and on-by-default in _some_ NixOS scripts, so they may get surprises when copying scripts from one place to the other.)
