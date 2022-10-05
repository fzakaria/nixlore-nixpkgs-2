From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall: move rpfilter to mangle.PREROUTING to fix conntrack
Date: Wed, 05 Oct 2022 07:56:38 +0000
Message-ID: <110197.c1268081613@nixpkgs.nixlore.dev>
In-Reply-To: <110197@nixpkgs.nixlore.dev>
References: <110197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110197#issuecomment-1268081613
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See [firewalld/firewalld#603](https://github.com/firewalld/firewalld/issues/603) for a similar issue fixed by moving the rpfilter check to the mangle table.

also adds `--validmark` to rpfilter
but this is not needed to fix my use case (wireguard)

https://ipset.netfilter.org/iptables-extensions.man.html

> rpfilter
> 
> Performs a reverse path filter test on a packet. If a reply to the packet would be sent via the same interface that the packet arrived on, the packet will match. [...]
> 
> --validmark
> Also use the packets' nfmark value when performing the reverse path route lookup.
