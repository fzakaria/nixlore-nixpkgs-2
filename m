From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Tue, 16 Aug 2022 13:35:18 +0000
Message-ID: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I activated `boot.initrd.systemd.enable = true` on my machine.
On the next boot, once logged in my Gnome session, I didn't have Wifi anymore.

The offending lines in dmesg:
```
[    9.892901] usbcore: registered new interface driver brcmfmac
[    9.998453] brcmfmac: brcmf_fw_alloc_request: using brcm/brcmfmac43602-pcie for chip BCM43602/1
[    9.998502] brcmfmac 0000:03:00.0: Direct firmware load for brcm/brcmfmac43602-pcie.Apple Inc.-MacBookPro12,1.bin failed with error -2
[    9.998524] brcmfmac 0000:03:00.0: Direct firmware load for brcm/brcmfmac43602-pcie.bin failed with error -2
```
`brcmfmac` is my wifi card driver.

It looks like systemd in the initrd is trying to load the kernel module but doesn't have / doesn't find the corresponding firmware.

For those affected, an ugly fix is to:
```sh
modprobe -r brcmfmac
modprobe brcmfmac
```

I'm on NixOS 22.05

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186963
