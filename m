From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/filesystems: mount-pstore.service improvements
Date: Mon, 26 Jul 2021 14:45:21 +0000
Message-ID: <124431.c886766733@nixpkgs.nixlore.dev>
In-Reply-To: <124431@nixpkgs.nixlore.dev>
References: <124431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124431#issuecomment-886766733
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My system has no `pstore` backend (neither `efi_pstore` because this system, Lenovo X201, does not support EFI, nor `ramoops` because it requires parameters like `mem_address=0x30000000 mem_size=0x100000 'memmap=0x100000$0x30000000'` to work) and thus `mount-pstore.service` now fails with:
```
-- Boot aa39f8583cf04d349906b9060d09f98d --
juil. 26 15:11:59 oignon jdxyhkqa3q589ji0y3y98aq4kppbfi01-mount-pstore.sh[679]: Persistent Storage backend was not registered in time.
juil. 26 15:11:59 oignon systemd[1]: mount-pstore.service: Main process exited, code=exited, status=1/FAILURE
juil. 26 15:11:59 oignon systemd[1]: mount-pstore.service: Failed with result 'exit-code'.
juil. 26 15:11:59 oignon systemd[1]: Failed to start mount-pstore.service.
```
My unknowledgeable guess is that some condition should be added somewhere to disable `mount-pstore.service` in my case,  maybe using the fact that `efiSupport = false`, or maybe something more clever.

I'm using `boot.kernelPackages = pkgs.linuxPackages_hardened`:
```
$ zgrep -i pstore /proc/config.gz 
CONFIG_EFI_VARS_PSTORE=m
# CONFIG_EFI_VARS_PSTORE_DEFAULT_DISABLE is not set
CONFIG_PSTORE=m
CONFIG_PSTORE_DEFLATE_COMPRESS=m
CONFIG_PSTORE_LZO_COMPRESS=m
CONFIG_PSTORE_LZ4_COMPRESS=m
CONFIG_PSTORE_LZ4HC_COMPRESS=m
# CONFIG_PSTORE_842_COMPRESS is not set
# CONFIG_PSTORE_ZSTD_COMPRESS is not set
CONFIG_PSTORE_COMPRESS=y
CONFIG_PSTORE_DEFLATE_COMPRESS_DEFAULT=y
# CONFIG_PSTORE_LZO_COMPRESS_DEFAULT is not set
# CONFIG_PSTORE_LZ4_COMPRESS_DEFAULT is not set
# CONFIG_PSTORE_LZ4HC_COMPRESS_DEFAULT is not set
CONFIG_PSTORE_COMPRESS_DEFAULT="deflate"
# CONFIG_PSTORE_CONSOLE is not set
# CONFIG_PSTORE_PMSG is not set
# CONFIG_PSTORE_FTRACE is not set
CONFIG_PSTORE_RAM=m
```
