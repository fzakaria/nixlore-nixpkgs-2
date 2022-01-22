From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot not installing on unstable
Date: Sat, 22 Jan 2022 02:03:06 +0000
Message-ID: <156121.c1019014930@nixpkgs.nixlore.dev>
In-Reply-To: <156121@nixpkgs.nixlore.dev>
References: <156121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156121#issuecomment-1019014930
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oooof, this fixes:

```
cole@jeffhyper ~
❯ sudo mkdir -p /boot/EFI/{systemd,BOOT}

cole@jeffhyper ~
❯ sudo env NIXOS_INSTALL_BOOLOADER=1 "/nix/store/4i923igvgj0r29cif8rsgaxn89x9j4h9-nixos-system-jeffhyper-22.05.20220120.bb27110/bin/switch-to-configuration" switch
systemd-boot not installed in ESP.
No default/fallback boot loader installed in ESP.
could not find any previously installed systemd-boot, installing.
Copied "/nix/store/cfhpzlarbhfw3scj91dcz5ai04ayfzik-systemd-249.7/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/systemd/systemd-bootx64.efi".
Copied "/nix/store/cfhpzlarbhfw3scj91dcz5ai04ayfzik-systemd-249.7/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/BOOT/BOOTX64.EFI".
warning: unknown experimental feature 'ca-references'
stopping the following units: hv-kvp.service, hv-vss.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, tailscaled.service
NOT restarting the following changed units: systemd-fsck@dev-disk-by\x2dlabel-BOOT.service
activating the configuration...
setting up /etc...
sops-install-secrets: Imported /etc/ssh/ssh_host_rsa_key with fingerprint 9800b3ce7c1c4ccfbd09095bd4ef0760fad2a89d
reloading user units for cole...
setting up tmpfiles
reloading the following units: dbus.service
restarting the following units: home-manager-cole.service, sshd.service
starting the following units: hv-kvp.service, hv-vss.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, tailscaled.service

```
