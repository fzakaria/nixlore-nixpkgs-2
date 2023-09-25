From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Mon, 25 Sep 2023 22:16:15 +0000
Message-ID: <254813.rc1336436899@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1336436899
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

Is `systemd.network` required to use the Rosenpass module? If so, what prevents support for `networking.wireguard`? Keep in mind that `systemd.network` is still disabled by default.
