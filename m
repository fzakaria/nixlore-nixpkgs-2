From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add `dhcpServerStaticLeaseConfig` option
Date: Wed, 10 Nov 2021 10:44:59 +0000
Message-ID: <145183.c965007761@nixpkgs.nixlore.dev>
In-Reply-To: <145183@nixpkgs.nixlore.dev>
References: <145183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145183#issuecomment-965007761
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit puzzled why the NixOS test `systemd-networkd-dhcpserver` fails. The client receives an IPv4 address but it's not the one statically assigned.

The systemd configurations look good to me:

```ini
# router: /etc/systemd/network/01-eth1.network
[Match]
Name=eth1

[Network]
Address=10.0.0.1/24
DHCPServer=true

[DHCPServerStaticLease]
Address=10.0.0.10
MACAddress=02:de:ad:be:ef:01
```

```ini
# client: /etc/systemd/network/40-eth1.network
[Match]
Name=eth1

[Link]
MACAddress=02:de:ad:be:ef:01

[Network]
DHCP=yes
IPv6PrivacyExtensions=kernel
Address=192.168.1.1/24
```

Marking this as ready for review to collect further opinions why this fails.
