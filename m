From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add AF_UNIX to allowed address families
Date: Sun, 10 Dec 2023 11:18:25 +0000
Message-ID: <259846.c1848935208@nixpkgs.nixlore.dev>
In-Reply-To: <259846@nixpkgs.nixlore.dev>
References: <259846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259846#issuecomment-1848935208
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really familiar with Lego nor the golang IP implementation, so I'm not sure at which point what I'm about to say is relevant.

Looking at your error message, it seems like lego does not think your link-local addr format is valid. I have a hunch about this.

`[fe80::1%eth0]:53` is not necessarily a valid IPv6 socket address (I know, wtf). Interfaces-as-scopeid support is not mandatory. Rust won't be able to parse this address, for instance.

The only mandatory scope id format, supported across all the IPv6 implementations, is the integer-based one. You can figure the id of your `eth0` interface using `cat /sys/class/net/eth0/ifindex`.

[RFC 4007](https://datatracker.ietf.org/doc/html/rfc4007):

> An implementation **SHOULD** support at least numerical indices that are non-negative decimal integers as <zone_id>. The default zone index, which should typically be 0 (see Section 6), is included in the integers. When <zone_id> is the default, the delimiter characters “%” and <zone_id> can be omitted. Similarly, if a textual representation of an IPv6 address is given without a zone index, it should be interpreted as <address>%<default ID>, where <default ID> is the default zone index of the scope that <address> has.
> An implementation **MAY** support other kinds of non-null strings as <zone_id>. However, the strings must not conflict with the delimiter character. The precise format and semantics of additional strings is implementation dependent. One possible candidate for these strings would be interface names, as interfaces uniquely disambiguate any scopes. In particular, interface names can be used as “default identifiers” for interfaces and links, because by default there is a one-to-one mapping between interfaces and each of those scopes as described in Section 6.

(emphasis's mine)
