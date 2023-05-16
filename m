From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloud-init module: adopt the settings format
Date: Tue, 16 May 2023 17:03:01 +0000
Message-ID: <229111.c1550048176@nixpkgs.nixlore.dev>
In-Reply-To: <229111@nixpkgs.nixlore.dev>
References: <229111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229111#issuecomment-1550048176
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that the (currently-ignored) defaults only include `renderers` not `activators` -- the latter should maybe be added as a default to make it use `networkd` for DHCP, which might also make #226216 unnecessary.

I don't think #226216 is unnecessary as cloud-init (on the first boot) is attempting to configure an ephemeral ipv4 address on the first interface before trying to fetch the provider network configuration. The dhcp request made by udhcp (and previously dhclient) will still be required to setup that ephemeral/bootstrap networking (see [EphemeralDHCPv4](https://github.com/canonical/cloud-init/blob/main/cloudinit/net/ephemeral.py#L313) used by many datasource to bootstrap the networking).
