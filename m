From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: test systemd-networkd-ipv6-prefix-delegation broken
Date: Mon, 24 Aug 2020 17:35:30 +0000
Message-ID: <96188.c679266668@nixpkgs.nixlore.dev>
In-Reply-To: <96188@nixpkgs.nixlore.dev>
References: <96188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96188#issuecomment-679266668
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When the router machine attempts to ping 2001:db8::, it gets replies from itself. Why is completely unclear to me, but the route it obtains for this address looks suspicious to me:

I haven't had a closer look at the test yet but I assume that `router` get's an IP in that subnet for a local interface. In that case it would be due to the [Subnet-Router anycast address](https://tools.ietf.org/html/rfc4291#section-2.6.1) (only get's added if forwarding is enabled, which is why that address can be used to reach a router/gateway from a client).

Should we revert the `iputils` bump in the meantime?
