From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a NixOS system with the linux_rpi* kernels fails with `Module ... not found in directory`
Date: Thu, 21 Apr 2022 14:54:47 +0000
Message-ID: <154163.c1105331913@nixpkgs.nixlore.dev>
In-Reply-To: <154163@nixpkgs.nixlore.dev>
References: <154163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154163#issuecomment-1105331913
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure if this is the same issue, but I am getting this on rpi3 with ahci

```
building '/nix/store/najsyhz7l9zgb9rwykfpl4ppaa5x9bwv-linux-5.10.92-1.20220118-modules-shrunk.drv'...
kernel version is 5.10.92
root module: md_mod
  copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/drivers/md/md-mod.ko.xz
root module: raid0
  dependency already copied: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/drivers/md/md-mod.ko.xz
  copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/drivers/md/raid0.ko.xz
root module: raid1
  dependency already copied: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/drivers/md/md-mod.ko.xz
  copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/drivers/md/raid1.ko.xz
root module: raid10
  dependency already copied: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/drivers/md/md-mod.ko.xz
  copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/drivers/md/raid10.ko.xz
root module: raid456
  copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/lib/raid6/raid6_pq.ko.xz
  copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/arch/arm64/lib/xor-neon.ko.xz
  copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/crypto/xor.ko.xz
  dependency already copied: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/drivers/md/md-mod.ko.xz
  copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/crypto/async_tx/async_tx.ko.xz
  copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/crypto/async_tx/async_xor.ko.xz
  copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/crypto/async_tx/async_pq.ko.xz
  copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/crypto/async_tx/async_memcpy.ko.xz
  copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/crypto/async_tx/async_raid6_recov.ko.xz
  copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/drivers/md/raid456.ko.xz
root module: ext2
  copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/fs/ext2/ext2.ko.xz
root module: ext4
  builtin dependency: ext4
root module: ahci
modprobe: FATAL: Module ahci not found in directory /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92
error: builder for '/nix/store/najsyhz7l9zgb9rwykfpl4ppaa5x9bwv-linux-5.10.92-1.20220118-modules-shrunk.drv' failed with exit code 1;
       last 10 log lines:
       >   copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/crypto/async_tx/async_pq.ko.xz
       >   copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/crypto/async_tx/async_memcpy.ko.xz
       >   copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/crypto/async_tx/async_raid6_recov.ko.xz
       >   copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/drivers/md/raid456.ko.xz
       > root module: ext2
       >   copying dependency: /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92/kernel/fs/ext2/ext2.ko.xz
       > root module: ext4
       >   builtin dependency: ext4
       > root module: ahci
       > modprobe: FATAL: Module ahci not found in directory /nix/store/9fy5l09vxxvjrz5dxvdb4mg3lspjadsn-linux-5.10.92-1.20220118-modules/lib/modules/5.10.92
       For full logs, run 'nix log /nix/store/najsyhz7l9zgb9rwykfpl4ppaa5x9bwv-linux-5.10.92-1.20220118-modules-shrunk.drv'.
error: 1 dependencies of derivation '/nix/store/[1gxg911gidg49md5n8vll8gfdzbqw254-stage-1-init.sh](http://1gxg911gidg49md5n8vll8gfdzbqw254-stage-1-init.sh/).drv' failed to build
error: 1 dependencies of derivation '/nix/store/a404g26v1gnq8bg7p2hab09askcbv7da-initrd-linux-5.10.92-1.20220118.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wiig4rhimxigcf5gbfcrpzd5gfabpch7-nixos-system-hephaestus-22.05pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qh6c45c035j7wph07qjjacmz4k98q5qs-deploy-hephaestus.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4hiabk2fy4idgvk85icjb7k6hxwxm6wx-deploy.drv' failed to build
```
