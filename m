From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberrypi 400: eth0: failed to connect to PHY
Date: Thu, 04 Aug 2022 18:10:32 +0000
Message-ID: <183019.c1205603097@nixpkgs.nixlore.dev>
In-Reply-To: <183019@nixpkgs.nixlore.dev>
References: <183019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183019#issuecomment-1205603097
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer. I've read through that issue and as far as I understand it, the OP of the PINN issue was missing the `CONFIG_BROADCOM_PHY` kernel module and adding it fixed it for them.

I am adding a bit more data points for my system:

`Model		: Raspberry Pi 400 Rev 1.1`
```console
$ sudo mii-tool -v eth0
eth0: negotiated 1000baseT-FD flow-control, link ok
  product info: vendor 00:08:85, model 36 rev 2
  basic mode:   autonegotiation enabled
  basic status: autonegotiation complete, link ok
  capabilities: 1000baseT-FD 100baseTx-FD 100baseTx-HD 10baseT-FD 10baseT-HD
  advertising:  1000baseT-FD 100baseTx-FD 100baseTx-HD 10baseT-FD 10baseT-HD flow-control
  link partner: 1000baseT-FD 100baseTx-FD 100baseTx-HD 10baseT-FD 10baseT-HD
```

```console
$ zgrep BROADCOM_PHY /proc/config.gz 
CONFIG_BROADCOM_PHY=y
```
```console
$ find /proc/device-tree/ -name "ethernet-phy*" -print
/proc/device-tree/scb/ethernet@7d580000/mdio@e14/ethernet-phy@1
```
