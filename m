From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-disk-image.sh doesn't work with partitionTableType="efi": Failed to open file system "/dev/block/254:1": No such file or directory
Date: Sat, 18 Jul 2020 04:44:40 +0000
Message-ID: <93381.c660424497@nixpkgs.nixlore.dev>
In-Reply-To: <93381@nixpkgs.nixlore.dev>
References: <93381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93381#issuecomment-660424497
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar problem when using `systemd-boot` in `qemu-vm.nix`. I believe udev is supposed to create those device nodes, however, udev isn't available in the more minimal linux environment given by `runInLinuxVM`. I ultimately just added the symlink manually for the required device:
https://github.com/NixOS/nixpkgs/blob/0ae51edb29dc6aa5f86c1e3686047032818af089/nixos/modules/virtualisation/qemu-vm.nix#L249-L251
