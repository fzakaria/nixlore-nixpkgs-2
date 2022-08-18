From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Thu, 18 Aug 2022 18:59:35 +0000
Message-ID: <186963.c1219837087@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1219837087
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure those lines are from stage 2, here are the lines before:
```
Aug 16 15:59:23 localhost systemd-tty-ask-password-agent[402]: Password query on /dev/tty1 finished successfully.
Aug 16 15:59:23 localhost zfs-import-ssd-start[170]: importing ZFS pool "ssd"...Successfully imported ssd
Aug 16 15:59:23 localhost systemd[1]: Finished Import ZFS pool "ssd".
Aug 16 15:59:23 localhost audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=zfs-import-ssd comm="systemd" exe="/nix/store/c90929k>
Aug 16 15:59:23 localhost kernel: audit: type=1130 audit(1660658363.323:9): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=zfs-import-ssd comm="system>
Aug 16 15:59:23 localhost systemd[1]: Mounting /sysroot...
Aug 16 15:59:23 localhost systemd[1]: Mounted /sysroot.
Aug 16 15:59:23 localhost systemd[1]: Reached target Initrd Root File System.
Aug 16 15:59:23 localhost systemd[1]: Reached target Local File Systems.
Aug 16 15:59:23 localhost systemd[1]: Starting Reload Configuration from the Real Root...
Aug 16 15:59:23 localhost systemd[1]: Starting Create Volatile Files and Directories...
Aug 16 15:59:23 localhost systemd[1]: Finished Create Volatile Files and Directories.
Aug 16 15:59:23 localhost audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-tmpfiles-setup comm="systemd" exe="/nix/store>
Aug 16 15:59:23 localhost systemd[1]: Reached target System Initialization.
Aug 16 15:59:23 localhost systemd[1]: Reached target Basic System.
Aug 16 15:59:23 localhost systemd[1]: System is tainted: var-run-bad
Aug 16 15:59:23 localhost systemd[1]: Reloading.
...
Aug 16 15:59:23 localhost systemd[1]: initrd-parse-etc.service: Deactivated successfully.
Aug 16 15:59:23 localhost systemd[1]: Finished Reload Configuration from the Real Root.
Aug 16 15:59:23 localhost audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=initrd-parse-etc comm="systemd" exe="/nix/store/c9092>
Aug 16 15:59:23 localhost audit[1]: SERVICE_STOP pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=initrd-parse-etc comm="systemd" exe="/nix/store/c90929>
Aug 16 15:59:23 localhost systemd[1]: Reached target Initrd File Systems.
Aug 16 15:59:23 localhost systemd[1]: Starting NixOS Activation...
Aug 16 15:59:23 localhost initrd-nixos-activation-start[469]: booting system configuration /nix/store/apjznxdaavmijkzavjjyn9v5lgibb4pd-nixos-system-nixos-macbook-22.05.>
Aug 16 15:59:23 localhost initrd-nixos-activation-start[469]: running activation script...
Aug 16 15:59:23 localhost initrd-nixos-activation-start[499]: setting up secrets for users...
Aug 16 15:59:23 localhost initrd-nixos-activation-start[520]: sops-install-secrets: Imported /etc/ssh/ssh_host_rsa_key as GPG key with fingerprint 1e84a7d21e750d2b9d454>
Aug 16 15:59:23 localhost initrd-nixos-activation-start[520]: sops-install-secrets: Imported /etc/ssh/ssh_host_ed25519_key as age key with fingerprint age1q2tee5p4ffxu6>
Aug 16 15:59:23 localhost initrd-nixos-activation-start[499]: setting up /etc...
Aug 16 15:59:24 nixos-macbook initrd-nixos-activation-start[499]: setting up secrets...
Aug 16 15:59:24 nixos-macbook initrd-nixos-activation-start[547]: sops-install-secrets: Imported /etc/ssh/ssh_host_rsa_key as GPG key with fingerprint 1e84a7d21e750d2b9>
Aug 16 15:59:24 nixos-macbook initrd-nixos-activation-start[547]: sops-install-secrets: Imported /etc/ssh/ssh_host_ed25519_key as age key with fingerprint age1q2tee5p4f>
Aug 16 15:59:24 nixos-macbook initrd-nixos-activation-start[665]: libkmod: kmod_config_parse: /etc/modprobe.d/nixos.conf line 4: ignoring bad line starting with '#'
Aug 16 15:59:24 nixos-macbook kernel: cfg80211: Loading compiled-in X.509 certificates for regulatory database
Aug 16 15:59:24 nixos-macbook kernel: cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
Aug 16 15:59:24 nixos-macbook kernel: platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
Aug 16 15:59:24 nixos-macbook kernel: cfg80211: failed to load regulatory.db
Aug 16 15:59:24 nixos-macbook kernel: usbcore: registered new interface driver brcmfmac
Aug 16 15:59:24 nixos-macbook kernel: brcmfmac: brcmf_fw_alloc_request: using brcm/brcmfmac43602-pcie for chip BCM43602/1
Aug 16 15:59:24 nixos-macbook kernel: brcmfmac 0000:03:00.0: Direct firmware load for brcm/brcmfmac43602-pcie.Apple Inc.-MacBookPro12,1.bin failed with error -2
Aug 16 15:59:24 nixos-macbook kernel: brcmfmac 0000:03:00.0: Direct firmware load for brcm/brcmfmac43602-pcie.bin failed with error -2
```

Here's what you asked:
```
nix-repl> nixosConfigurations.nixos-macbook.config.boot.initrd.kernelModules 
[ "zfs" "spl" "dm_mod" ]

nix-repl> nixosConfigurations.nixos-macbook.config.boot.initrd.availableKernelModules
[ "xhci_pci" "ahci" "usbhid" "usb_storage" "sd_mod" "md_mod" "raid0" "raid1" "raid10" "raid456" "ext2" "ext4" "ahci" "sata_nv" "sata_via" "sata_sis" "sata_uli" "ata_piix" "pata_marvell" "sd_mod" "sr_mod" "mmc_block" "uhci_hcd" "ehci_hcd" "ehci_pci" "ohci_hcd" "ohci_pci" "xhci_hcd" "xhci_pci" "usbhid" "hid_generic" "hid_lenovo" "hid_apple" "hid_roccat" "hid_logitech_hidpp" "hid_logitech_dj" "hid_microsoft" "hid_cherry" "pcips2" "atkbd" "i8042" "rtc_cmos" ]
```

I also checked the initrd, and I couldn't find the driver or the firmware.
