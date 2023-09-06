From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networkmanager: default firewallBackend to nftables, remove firewallBackend
Date: Wed, 06 Sep 2023 09:02:52 +0000
Message-ID: <240918.c1707953508@nixpkgs.nixlore.dev>
In-Reply-To: <240918@nixpkgs.nixlore.dev>
References: <240918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240918#issuecomment-1707953508
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't we switch the `iptables` binary to `iptables-nftables-compat` in https://github.com/NixOS/nixpkgs/pull/81172, so even with `config.networking.nftables.enable` set to `false` (the default still?) all iptables rules are in fact also nft rules?

[NetworkManager also seems to have an autodetection mode](https://networkmanager.dev/blog/networkmanager-1-32/), which will use `nft` as soon as an `nft` binary is available, and only fall back in case only `iptables` binary is present. I assume most distros these days have an `nft` in `$PATH`.

I'd probably change this config option to default to being /unset/, and make sure nftables is in the NetworkManager `$PATH`, so it normally uses `nft`. This matches closer the behaviour on other distros, and follows the principle of least surprise.

People who then explicitly want to still use the `iptables` binary (to see the NetworkManager-configured rules in an `iptables-nftables-compat`/`iptables-legacy` invocation) could set the option, but leaving the option unset in NixOS, and having NetworkManager use its default logic seems like the right path forward to me.
