From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sat, 08 Jul 2023 07:55:25 +0000
Message-ID: <240982.c1626901249@nixpkgs.nixlore.dev>
In-Reply-To: <240982@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#issuecomment-1626901249
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Spending some time with this, I wonder why is the usecase for having pool6 in both sides when it seems to be unique per instance, am I wrong?

I'm not sure what you mean with "both sides".

> There should be an assert to prevent multi-instances to share the same name, i.e. siit.default / nat64.default should not be possible because of the state problem.

I don't see any mention of this in the documentation: are you sure it breaks? As far as I understand, the NAT64 and SIIT live in different kernel modules.

> Maybe documentation should make it clear that Jool will never make NAT64 work locally because of the usage of dst_output for sending packets, preventing to act on packets before POSTROUTING chain.

It is well documented: see "Why is my ping not working?" in the [FAQ](https://nicmx.github.io/Jool/en/faq.html).

> Also, it's not clear what is the compatibility with nftables.

You can use jool as an iptables plugin for more flexibility in applying the translation, the same can't be easily done with nftables because it's not possible to extend `nft` without patching it (see https://github.com/NICMx/Jool/issues/285).

Anyway, these issues have little to do with this PR.
