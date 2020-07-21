From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/networkd: Set Gateway= in [Network] section instead of [Route]
Date: Tue, 21 Jul 2020 14:53:17 +0000
Message-ID: <93589.c661909858@nixpkgs.nixlore.dev>
In-Reply-To: <93589@nixpkgs.nixlore.dev>
References: <93589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93589#issuecomment-661909858
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I might know how this came about. If you read the man page for `systemd.network(5)`, it lists two different `Gateway=` options. The first one is in the `[Network]` block:

> `Gateway=`
>     The gateway address, which must be in the format described in `inet_pton(3)`. This is a short-hand for a `[Route]` section only containing a `Gateway` key. This option may be specified more than once.

The second one is in the `[Route]` block (which is what this code sets):

> `Gateway=`
>               Takes the gateway address or special value "_dhcp". If "_dhcp", then the gateway address provided by DHCP (or in the IPv6 case, provided by IPv6 RA) is used.

Notably, it doesn't say anything about being able to be specified multiple times. In addition, the top-level documentation for `[Route]` says "The `[Route]` section accepts the following keys. Specify several `[Route]` sections to configure several routes."

So it seems that the existing code is indeed wrong and that this fix makes sense.

The other alternative would be for NixOS to set the `Gateway=` option in the `[Network]` section instead, which may have been the original intention from reading the documentation. The `GatewayOnLink=false` bit seems unnecessary too because `false` is the default anyway.
