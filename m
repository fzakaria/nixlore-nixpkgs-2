From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd-nftables: init at 2.3.3
Date: Mon, 21 Aug 2023 17:00:13 +0000
Message-ID: <239028.c1686704854@nixpkgs.nixlore.dev>
In-Reply-To: <239028@nixpkgs.nixlore.dev>
References: <239028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239028#issuecomment-1686704854
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, the ordering is defined if priority is different.

That's true, my statement was a bit oversimplified.

However, in reality issues would arise in conjunction with stuff like `filterForward`, as both that and miniupnpd's default scripts use the same chain priority (`filter`, i.e. `0`):

* https://github.com/miniupnp/miniupnp/blob/master/miniupnpd/netfilter_nft/scripts/nft_init.sh#L22-L23
* https://github.com/NixOS/nixpkgs/blob/5d74a825b578781e1712f3f5a1e7265317aaaf39/nixos/modules/services/networking/firewall-nftables.nix#L150

and one chain's `deny` would override the others `accept`.

The solution is to `jump miniupnpd` (as done by the default scripts), but that can only be done within the same table.

~Another way to solve this could be to use slightly altered table dedicated to miniupnpd, adjust its priority to run before the NixOS fw and set a mark on the packets so we can match in the NixOS fw chains and accept these.~ nvm, it slipped my mind that we can't easily make miniupnpd add a "mark" rule into the filter chain, it just adds "accept"-s.
