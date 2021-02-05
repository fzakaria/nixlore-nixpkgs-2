From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AX200 Bluetooth doesn't work on NixOS
Date: Fri, 05 Feb 2021 00:02:31 +0000
Message-ID: <93452.c773683856@nixpkgs.nixlore.dev>
In-Reply-To: <93452@nixpkgs.nixlore.dev>
References: <93452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93452#issuecomment-773683856
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have a [TP-Link AX3000 (Archer TX3000E)](https://www.amazon.com/TP-Link-Bluetooth-Ultra-Low-Archer-TX3000E/dp/B07ZV2CJL2). In `lsusb -t -v`, these are probably it

```
/:  Bus 03.Port 1: Dev 1, Class=root_hub, Driver=xhci_hcd/14p, 480M
    ID 1d6b:0002 Linux Foundation 2.0 root hub
    |__ Port 3: Dev 2, If 0, Class=Wireless, Driver=btusb, 12M
        ID 8087:0029 Intel Corp. 
    |__ Port 3: Dev 2, If 1, Class=Wireless, Driver=btusb, 12M
        ID 8087:0029 Intel Corp. 
```

Weirdly, they take two interfaces.

```
$ lspci | grep AX
02:00.0 Network controller: Intel Corporation Wi-Fi 6 AX200 (rev 1a)
```

`dmesg` is little different

```
[  +0,007199] Bluetooth: hci0: Bootloader revision 0.3 build 0 week 24 2017
[  +0,000972] Bluetooth: hci0: Device revision is 1
[  +0,000003] Bluetooth: hci0: Secure boot is enabled
[  +0,000002] Bluetooth: hci0: OTP lock is enabled
[  +0,000002] Bluetooth: hci0: API lock is enabled
[  +0,000001] Bluetooth: hci0: Debug lock is disabled
[  +0,000002] Bluetooth: hci0: Minimum firmware build 1 week 10 2014
[  +0,000005] Bluetooth: hci0: Found device firmware: intel/ibt-20-1-3.sfi
[  +0,000003] video LNXVIDEO:00: Restoring backlight state
[  +0,000006] PM: suspend exit
[  +0,029815] firewire_core 0000:06:01.0: rediscovered device fw0
[  +1,223484] e1000e: eth1 NIC Link is Down
[  +0,229886] iwlwifi 0000:02:00.0: Applying debug destination EXTERNAL_DRAM
[  +0,059989] Bluetooth: hci0: Waiting for firmware download to complete
[  +0,000004] Bluetooth: hci0: Firmware loaded in 1510643 usecs
[  +0,000028] Bluetooth: hci0: Waiting for device to boot
[  +0,014758] Bluetooth: hci0: Device booted in 14435 usecs
[  +0,000006] Bluetooth: hci0: Found Intel DDC parameters: intel/ibt-20-1-3.ddc
[  +0,001998] Bluetooth: hci0: Applying Intel DDC parameters completed
[  +0,077835] iwlwifi 0000:02:00.0: FW already configured (0) - re-configuring
```

Nothing about LE and both Bluetooth and Wi-Fi work just fine.

That is on Ubuntu 20.04, kernel (5.4.0-62-generic). I thought it was the latest but it got stuck in the LTS pit again :woman_shrugging: let me update. And in the past, I [checked](https://github.com/NixOS/nixpkgs/issues/93452#issuecomment-723871144) that it works fine on NixOS with 5.9 series kernel.
