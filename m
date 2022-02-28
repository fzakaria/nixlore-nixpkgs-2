From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: Add peers.*.publicKeyFile as an alternative to publicKey
Date: Mon, 28 Feb 2022 18:24:33 +0000
Message-ID: <160086.rc816142966@nixpkgs.nixlore.dev>
In-Reply-To: <160086.patch.4373c2da2632@nixpkgs.nixlore.dev>
References: <160086@nixpkgs.nixlore.dev> <160086.patch.4373c2da2632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160086#discussion_r816142966
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -272,22 +280,25 @@ let
> [...]
>        refreshSuffix = optionalString dynamicRefreshEnabled "-refresh";
>      in
> -      "wireguard-${interfaceName}-peer-${unitName}${refreshSuffix}";
> +    "wireguard-${interfaceName}-peer-${unitName}${refreshSuffix}";
>  
>    generatePeerUnit = { interfaceName, interfaceCfg, peer }:
>      let
> +      peerName = if peer.publicKey != null then peer.publicKey else toString peer.publicKeyFile;

Using the path to the public key as a peer name can cause conflicts. This also relates to https://github.com/NixOS/nixpkgs/pull/71737 which tried to allow explicitly naming peers, which might be needed to not cause this problem. Ping @delroth @ivan @Lassulus @grahamc
