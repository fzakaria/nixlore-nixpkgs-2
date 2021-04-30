From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard module: generatePrivateKeyFile: Fix chmod security race
Date: Fri, 30 Apr 2021 17:08:13 +0000
Message-ID: <121294.rc624032242@nixpkgs.nixlore.dev>
In-Reply-To: <121294.patch.0dc08b41385e@nixpkgs.nixlore.dev>
References: <121294@nixpkgs.nixlore.dev> <121294.patch.0dc08b41385e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121294#discussion_r624032242
X-GitHub-Login: dotlambda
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

This is automatic:

https://github.com/NixOS/nixpkgs/blob/c709fd42d9f7b7df45dd730dbe5b56817dfe0e5b/nixos/modules/system/boot/systemd.nix#L213
