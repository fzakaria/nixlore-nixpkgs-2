From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do i use iptables legacy
Date: Wed, 31 Aug 2022 16:32:01 +0000
Message-ID: <179741.c1233165162@nixpkgs.nixlore.dev>
In-Reply-To: <179741@nixpkgs.nixlore.dev>
References: <179741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179741#issuecomment-1233165162
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nftables breaks kubernetes so it is unusable also the default firewall is way to insecure I need to be able to set input output forward to default to drop because I dont trust tor without that I need prerouting for full system torify and full router torify and post routing to masquerade between different subnets and vlans

Can you be a bit more precise, and provide some references on why/how nftables breaks kubernetes? We use iptables-nftables-compat, so you (or kubernetes) should still be able to invoke iptables, it'd just internally be configured in the nft ruleset. See https://developers.redhat.com/blog/2020/08/18/iptables-the-two-variants-and-their-relationship-with-nftables#using_iptables_nft for details.
