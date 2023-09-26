From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Tue, 26 Sep 2023 08:51:20 +0000
Message-ID: <254813.rc1336860257@nixpkgs.nixlore.dev>
In-Reply-To: <254813.rc1336436899@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.rc1336436899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1336860257
X-GitHub-Login: lorenzleutgeb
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

No, it is not required. That's why this is "just" a warning, and not an an error (via assertion). It is also possible to use `networking.wireguard`, or any other NixOS mechanism to configure WireGuard, or not to use any NixOS mechanism to configure WireGuard at all. Rosenpass will still happily call `wg set` independently of how the WireGuard interface and peers are configured. We wanted to allow all of these use cases, but think that issuing a warning if the "canonical" configuration via `systemd.network` is missing, will be helpful for most users.

Note that the documentation of `networking.wireguard` states the following, which made us prefer `systemd.network`:
https://github.com/NixOS/nixpkgs/blob/261abe8a44a7e8392598d038d2e01f7b33cf26d0/nixos/modules/services/networking/wireguard.nix#L516-L518

It is also why we did not include it in the lookup code that will issue the warning. It would be possible to search both:

 * `networking.wireguard.interfaces.<name>.peers.*.publicKey` (currently *not* implemented)
 * `systemd.network.netdevs.<name>.wireguardPeers.*.PublicKey` (currently implemented)

If you insist on also checking `network.wireguard.*` even though its documentation says it should not be used for "new things" (like the Rosenpass module, IMO), we can add it.
