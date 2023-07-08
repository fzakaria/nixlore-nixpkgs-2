From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sat, 08 Jul 2023 12:07:56 +0000
Message-ID: <240982.c1627191529@nixpkgs.nixlore.dev>
In-Reply-To: <240982@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#issuecomment-1627191529
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Spending some time with this, I wonder why is the usecase for having pool6 in both sides when it seems to be unique per instance, am I wrong?
>
> I'm not sure what you mean with "both sides".

I meant that `pool6` is a property of siit and nat64, but if you share the same instance, it seems like they are "globally shared" and common anyway, so moving pool6 as a property of the instance rather than the particular translator seems interesting.

>
> > There should be an assert to prevent multi-instances to share the same name, i.e. siit.default / nat64.default should not be possible because of the state problem.
>
> I don't see any mention of this in the documentation: are you sure it breaks? As far as I understand, the NAT64 and SIIT live in different kernel modules.

Yes, but no:

https://www.jool.mx/en/usr-flags-instance.html

> <name>, the name of the instance to add or remove, exists to differentiate separate instances loaded in the same network namespace. You will need it later to configure other aspects of the instance.

> It can be up to 15 printable ASCII characters, and defaults to “default.”

> All instances that share stateness and namespace **must have** different names.

(emphasis mine)

I also got strange to debug state issues whenever I shared the names where NAT64 stopped working and SIIT resumed working and vice-versa.

>
> > Maybe documentation should make it clear that Jool will never make NAT64 work locally because of the usage of dst_output for sending packets, preventing to act on packets before POSTROUTING chain.
>
> It is well documented: see "Why is my ping not working?" in the [FAQ](https://nicmx.github.io/Jool/en/faq.html).

Yeah, I just meant to make it part of our own documentation for now because it's a pretty big deal and "Why is my ping not working" does not sound the same as "NAT64 cannot work on the same machine except if you use network namespaces and veth pairs (NBT)". But YMMV.

> > Also, it's not clear what is the compatibility with nftables.
>
> You can use jool as an iptables plugin for more flexibility in applying the translation, the same can't be easily done with nftables because it's not possible to extend `nft` without patching it (see [NICMx/Jool#285](https://github.com/NICMx/Jool/issues/285)).

Correct.

> Anyway, these issues as has little to do with this PR.

Yes, those are only "usability reports" after taking this PR for a walk. I ended up dropping Jool for now because it does not fit in my usecases due to those many shortcomings and as you say, has nothing to do with this PR intrinsically — thank you for all the work, this was nice :).
