From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot see iptables masquerade rule set by systemd since 21.11
Date: Tue, 22 Feb 2022 18:16:59 +0000
Message-ID: <156041.c1048079788@nixpkgs.nixlore.dev>
In-Reply-To: <156041@nixpkgs.nixlore.dev>
References: <156041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156041#issuecomment-1048079788
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datafoo, you should see `table {ip,ip6} io.systemd.nat` nftable tables when invoking `nft list tables`, which is where systemd keeps its nft rules.

iptables rules configured with the `iptables` command are in `table {ip,ip6} {filter,nat,mangle}`.

I think this is mostly a matter of updating the release notes, and raising awareness, that nftables is used, the `iptables` command is only managing some tables in the nft system, and that there's more rules than what you can see with `iptables`. I'll try to come up with a PR updating the release notes in that regard.

It might not be possible to translate some nftable rules to a iptables syntax - I'm not sure if logging a warning breaks backwards compat with some tools relying on iptables output…
