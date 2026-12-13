From: "mmulqueen" <mmulqueen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox: add a hybrid cloud image
Date: Sun, 13 Dec 2026 16:31:13 +0000
Message-ID: <594909.c7675993948@nixpkgs.nixlore.dev>
In-Reply-To: <594909@nixpkgs.nixlore.dev>
References: <594909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594909#issuecomment-7675993948
X-GitHub-Login: mmulqueen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested proxmoxCloudImageHybrid.x86_64-linux, built from this PR head with Nix 2.31.2. It was a NixOS 27.05pre-git image with Linux 6.18.65, GRUB 2.14 and cloud-init 26.2. I booted it under KVM on an Ubuntu 26.04 LTS host (kernel 7.0.0-34-generic), with a NoCloud seed disk attached each time. In every configuration below it reached a login prompt and cloud-init applied the seed:

  - UEFI, QEMU: QEMU 10.2.1 (1:10.2.1+ds-1ubuntu3.3), q35 machine type, OVMF (edk2 2025.11-3ubuntu7.3). The guest confirmed it booted via UEFI.
  - UEFI, Cloud Hypervisor: Cloud Hypervisor v54.1.0 with Debian's CLOUDHV.fd edk2 firmware (cloudhv-efi-x86-64 2026.08+ds-3). The guest confirmed it booted via UEFI (and CLOUDHV.fd only supports UEFI, which is why I raised #593170)
  - Legacy BIOS, QEMU: QEMU 10.2.1 with SeaBIOS 1.17.0 (1.17.0-1ubuntu1).

I have also reviewed the diff.
