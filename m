From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: prepare tests for formatters
Date: Wed, 20 Apr 2022 17:49:21 +0000
Message-ID: <161703.c1104241122@nixpkgs.nixlore.dev>
In-Reply-To: <161703@nixpkgs.nixlore.dev>
References: <161703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161703#issuecomment-1104241122
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm sadly I get this error when running the test:
```
...
client: must succeed: ip -4 route list table 23 | head -n4
node1 # [    8.853316] systemd-networkd[621]: eth1: Gained IPv6LL
(finished: must succeed: ip -4 route list table 23 | head -n4, in 0.03 seconds)
Test "check vrf routing tables" failed with error: "
    Routing tables don't match!
    Expected:
      broadcast 192.168.1.0 dev eth1 proto kernel scope link src 192.168.1.1
192.168.1.0/24 dev eth1 proto kernel scope link src 192.168.1.1
local 192.168.1.1 dev eth1 proto kernel scope host src 192.168.1.1
broadcast 192.168.1.255 dev eth1 proto kernel scope link src 192.168.1.1
    Actual:
      192.168.1.0/24 dev eth1 proto kernel scope link src 192.168.1.1
local 192.168.1.1 dev eth1 proto kernel scope host src 192.168.1.1
broadcast 192.168.1.255 dev eth1 proto kernel scope link src 192.168.1.1
    "
...
```
