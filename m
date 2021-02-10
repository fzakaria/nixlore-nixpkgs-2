From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.networking.scripted.macvlan.x86_64-linux fails, blocking the channels
Date: Wed, 10 Feb 2021 19:13:15 +0000
Message-ID: <102482.c776945212@nixpkgs.nixlore.dev>
In-Reply-To: <102482@nixpkgs.nixlore.dev>
References: <102482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102482#issuecomment-776945212
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this is caused by two different interfaces getting the same IP via DHCP.

From the [failed test log](https://hydra.nixos.org/build/135856814/nixlog/1):
```
client: must succeed: ip addr >&2
client # 1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
client #     link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
client #     inet 127.0.0.1/8 scope host lo
client #        valid_lft forever preferred_lft forever
client #     inet6 ::1/128 scope host
client #        valid_lft forever preferred_lft forever
client # 2: eth0: <BROADCAST,MULTICAST> mtu 1500 qdisc noop state DOWN group default qlen 1000
client #     link/ether 52:54:00:12:34:56 brd ff:ff:ff:ff:ff:ff
client # 3: eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
client #     link/ether 52:54:00:12:01:01 brd ff:ff:ff:ff:ff:ff
client #     inet 192.168.1.2/24 brd 192.168.1.255 scope global dynamic noprefixroute eth1
client #        valid_lft 599sec preferred_lft 524sec
client #     inet6 fd00:1234:5678:1::2/128 scope global dynamic noprefixroute
client #        valid_lft 596sec preferred_lft 371sec
client #     inet6 fe80::5054:ff:fe12:101/64 scope link
client #        valid_lft forever preferred_lft forever
client # 4: macvlan@eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
client #     link/ether 76:d5:5f:3b:0b:1d brd ff:ff:ff:ff:ff:ff
client #     inet 192.168.1.2/24 brd 192.168.1.255 scope global dynamic noprefixroute macvlan
client #        valid_lft 596sec preferred_lft 521sec
client #     inet6 fe80::74d5:5fff:fe3b:b1d/64 scope link
client #        valid_lft forever preferred_lft forever
```
Both `eth1` and `macvlan@eth1` have IP `192.168.1.2`, so `ping 192.168.1.3` fails.

[Successful test log](https://hydra.nixos.org/build/136779925/log) looks like this:
```
client: must succeed: ip addr >&2
client # 1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
client #     link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
client #     inet 127.0.0.1/8 scope host lo
client #        valid_lft forever preferred_lft forever
client #     inet6 ::1/128 scope host
client #        valid_lft forever preferred_lft forever
client # 2: eth0: <BROADCAST,MULTICAST> mtu 1500 qdisc noop state DOWN group default qlen 1000
client #     link/ether 52:54:00:12:34:56 brd ff:ff:ff:ff:ff:ff
client # 3: eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
client #     link/ether 52:54:00:12:01:01 brd ff:ff:ff:ff:ff:ff
client #     inet 192.168.1.2/24 brd 192.168.1.255 scope global dynamic noprefixroute eth1
client #        valid_lft 593sec preferred_lft 518sec
client #     inet6 fe80::5054:ff:fe12:101/64 scope link
client #        valid_lft forever preferred_lft forever
client # 4: macvlan@eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
client #     link/ether 62:b5:89:12:9c:88 brd ff:ff:ff:ff:ff:ff
client #     inet 192.168.1.3/24 brd 192.168.1.255 scope global dynamic noprefixroute macvlan
client #        valid_lft 599sec preferred_lft 524sec
client #     inet6 fd00:1234:5678:1::2/128 scope global dynamic noprefixroute
client #        valid_lft 595sec preferred_lft 370sec
client #     inet6 fe80::60b5:89ff:fe12:9c88/64 scope link
client #        valid_lft forever preferred_lft forever
```
Here, `macvlan@eth1` has IP `192.168.1.3` as it is supposed to.
