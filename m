From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add `dhcpServerStaticLeaseConfig` option
Date: Fri, 12 Nov 2021 23:36:19 +0000
Message-ID: <145183.c967728473@nixpkgs.nixlore.dev>
In-Reply-To: <145183@nixpkgs.nixlore.dev>
References: <145183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145183#issuecomment-967728473
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. It looks like systemd is not behaving according to the DHCPServerStaticLease config: the on-wire DHCPDISCOVER has the expected MAC, but the on-wire DHCPOFFER does not have the expected IP.

A few hypotheses:
1. The version of systemd does not support `DHCPServerStaticLease`
2. There is a bug in systemd.

I vaguely recall that when systemd doesn't recognize a directive it sometimes (?) logs this without the unit field, i.e. `journalctl -u systemd-networkd.service` would not find it. `journalctl | -i dhcp` might be worth a look?
