From: "DB8LE" <DB8LE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.efi.efiSysMountPoint doesn't work as expected
Date: Sat, 29 Nov 2025 09:41:09 +0000
Message-ID: <127727.c3591512129@nixpkgs.nixlore.dev>
In-Reply-To: <127727@nixpkgs.nixlore.dev>
References: <127727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127727#issuecomment-3591512129
X-GitHub-Login: DB8LE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to still be having this issue. I followed the configuration in the [wiki entry about keeping kernels on the main partition](https://nixos.wiki/wiki/Bootloader#Keeping_kernels.2Finitrd_on_the_main_partition) on a new install, and the system seems to completely ignore the efiSysMountPoint when installing GRUB. It is just installing everything to /boot no matter what path i set in efiSysMountPoint, which results in the system being unbootable if the ESP isn't actually mounted at /boot.

Everything works if I just mount my ESP to /boot, but that doesn't result in the kernels being stored on the root partition. This is no longer a problem for me, since I have resized my boot partition to fit the kernels, but as Windows makes the boot partition 100MB per default, that means there is no space for kernels left if one tries to dual boot.

Steps to recreate this issue are as simple as setting up a new NixOS 25.05 installation, setting the ESP to be mounted anywhere but /boot, and specify that (or any, it doesn't matter) path in the efiSysMountPoint config option.
