From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: test systemd-networkd-ipv6-prefix-delegation broken
Date: Tue, 25 Aug 2020 07:33:43 +0000
Message-ID: <96188.c679857245@nixpkgs.nixlore.dev>
In-Reply-To: <96188@nixpkgs.nixlore.dev>
References: <96188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96188#issuecomment-679857245
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the routing table of the ISP:
```
::1 dev lo proto kernel metric 256 pref medium
2001:db8::/64 dev eth1 proto kernel metric 256 pref medium
fe80::/64 dev eth1 proto kernel metric 256 pref medium
```
It's clear that the ISP machine does not know how to answer pings from any prefix within `2001:db8::/36` without it being exactly `2001:db8::/64` by chance. The ISP delegates prefixes from `2001:db8::/36` but does not have a routable entry for any but one `/64` prefix. IMO the correct fix here is to use `2001:db8::/36` to have a route for all delegated prefixes.
