From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireguard: add option to set firewall mark and mtu
Date: Sat, 10 Sep 2022 18:21:47 +0000
Message-ID: <189176.rc967686904@nixpkgs.nixlore.dev>
In-Reply-To: <189176.rc962332283@nixpkgs.nixlore.dev>
References: <189176@nixpkgs.nixlore.dev> <189176.rc962332283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189176#discussion_r967686904
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -137,6 +137,32 @@ let
> [...]
>          '';
>        };
> +
> +      fwMark = mkOption {
> +        default = null;
> +        type = with types; nullOr string;
> +        example = "0x6e6978";
> +        description = lib.mdDoc ''Mark all wireguard packets originating from

alright, enough time passed that I decided on my own. some inconsistencies in documentation for some other wireguard options bothered me enough to add a commit to bring these in line with the rest.
