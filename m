From: "jonrouleau" <jonrouleau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-networkd config rejects special option "none" for netdev MACAddress
Date: Wed, 15 Mar 2023 17:03:13 +0000
Message-ID: <221348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221348
X-GitHub-Login: jonrouleau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Netdev MACAddress field should accept special value of "none" but is rejected with error:
```
Systemd Netdev field `MACAddress' must be a valid mac address.
```


[systemd.netdev(5)](https://www.freedesktop.org/software/systemd/man/systemd.netdev.html):
```
[NETDEV] SECTION OPTIONS
[...]
       MACAddress=
           Specifies the MAC address to use for the device, or takes the special value "none". When "none", systemd-networkd does
           not request the MAC address for the device, and the kernel will assign a random MAC address. [...]
```

https://github.com/NixOS/nixpkgs/blob/ac718d02867a84b42522a0ece52d841188208f2c/nixos/modules/system/boot/networkd.nix#L167

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221348
