From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Tue, 16 Aug 2022 14:06:43 +0000
Message-ID: <186963.c1216687208@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1216687208
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got an emergency shell in the initrd and I could find this driver anywhere... So my analysis was wrong.

I checked my logs again and saw that the driver is loaded at stage 2 during the activation phase:
```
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
Aug 16 15:59:24 nixos-macbook systemd[1]: initrd-nixos-activation.service: Deactivated successfully.
Aug 16 15:59:24 nixos-macbook systemd[1]: Finished NixOS Activation.
Aug 16 15:59:24 nixos-macbook audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=initrd-nixos-activation comm="systemd" exe="/nix/>
Aug 16 15:59:24 nixos-macbook audit[1]: SERVICE_STOP pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=initrd-nixos-activation comm="systemd" exe="/nix/s>
Aug 16 15:59:24 nixos-macbook systemd[1]: Reached target Initrd Default Target.
Aug 16 15:59:24 nixos-macbook systemd[1]: Starting Cleaning Up and Shutting Down Daemons...
Aug 16 15:59:24 nixos-macbook systemd[1]: Stopped target Initrd Default Target.
Aug 16 15:59:24 nixos-macbook systemd[1]: Stopped target Basic System.
Aug 16 15:59:24 nixos-macbook systemd[1]: Stopped target Initrd Root Device.
Aug 16 15:59:24 nixos-macbook systemd[1]: Stopped target Path Units.
Aug 16 15:59:24 nixos-macbook systemd[1]: Stopped target Slice Units.
Aug 16 15:59:24 nixos-macbook systemd[1]: Stopped target Socket Units.
Aug 16 15:59:24 nixos-macbook systemd[1]: Stopped target System Initialization.
Aug 16 15:59:24 nixos-macbook systemd[1]: Stopped target Swaps.
Aug 16 15:59:24 nixos-macbook systemd[1]: Stopped target Timer Units.
Aug 16 15:59:24 nixos-macbook systemd[1]: systemd-sysctl.service: Deactivated successfully.
Aug 16 15:59:24 nixos-macbook systemd[1]: Stopped Apply Kernel Variables.
```

I have no clue why systemd in the initrd breaks this.
