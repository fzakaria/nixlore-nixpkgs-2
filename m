From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config generates incorrect config for Synology VMs
Date: Mon, 22 Jun 2020 18:23:13 +0000
Message-ID: <91300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91300
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running nixos-generate-config on a Synology powered VM incurs two bugs:

~~1) If a SCSI device is used (as it is the default) in Synology, the script fails to detect virtio_scsi as being required. This leads to udev being stuck during boot, waiting for the devices to appear.~~

Fixed in https://github.com/NixOS/nixpkgs/pull/91316

2) It incorrectly sets `virtualisation.hypervGuest.enable = true;`, which adds kernel modules that are not loadable outside a hypervGuest. It should set `services.qemuGuest.enable = true;` instead. This leads to kernel error messages due to unloadable kernel modules, and not loading the right guest tools.

At least 2) is due to systemd-detect-virt incorrectly detecting "microsoft". That's a bug that needs to be fixed upstream, either we should document it somewhere or try to detect it in nixos-generate-config ourselves. 

**To Reproduce**
Steps to reproduce the behavior:
1. Get a Synology Disk Station
2. Setup VM using default SCSI devices
3. Follow nixos installation instructions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91300
