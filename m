From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Tue, 26 Sep 2023 21:52:47 +0000
Message-ID: <254813.rc1337819313@nixpkgs.nixlore.dev>
In-Reply-To: <254813.rc1336436899@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.rc1336436899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1337819313
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,162 @@
> [...]
> +        netdevsList = attrValues config.systemd.network.netdevs;
> +        publicKeyInNetdevs = peer: any (netdev: any (publicKeyInWireguardPeers peer) netdev.wireguardPeers) netdevsList;
> +        publicKeyInWireguardPeers = peer: x: x.wireguardPeerConfig ? PublicKey && x.wireguardPeerConfig.PublicKey == peer.peer;
> +
> +        # NOTE: In the message below, we tried to refer to
> +        # options.systemd.network.netdevs."<name>".wireguardPeers.*.PublicKey
> +        # directly, but don't know how to traverse "<name>" and * in this path.
> +        warningMsg = peer: "It appears that you have configured a Rosenpass peer with the Wireguard public key '${peer.peer}' but there is no corresponding Wireguard peer configuration in any of `${options.systemd.network.netdevs}.\"<name>\".wireguardPeers.*.PublicKey`. While this may work as expected, such a scenario is unusual. Please double-check your configuration.";

Ah, I wasn't aware of the `networking.wireguard` warning. I see that you are now checking all various wireguard config methods in the warning, which is great.
