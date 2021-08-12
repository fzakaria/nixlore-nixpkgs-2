From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i686-linux bash segfaults in QEMU VM on x86_64 host
Date: Thu, 12 Aug 2021 11:04:14 +0000
Message-ID: <133608.c897546207@nixpkgs.nixlore.dev>
In-Reply-To: <133608@nixpkgs.nixlore.dev>
References: <133608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133608#issuecomment-897546207
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danielfullmer can you confirm this with your Threadripper 3970X?
```
$ wget https://channels.nixos.org/nixos-21.05/latest-nixos-minimal-x86_64-linux.iso
$ qemu-system-x86_64 -M pc,accel=kvm -m 2G -cpu host -cdrom latest-nixos-minimal-x86_64-linux.iso
```
In the VM:
```
$ nix-build "<nixpkgs>" -A pkgsi686Linux.bash
$ result/bin/bash
```
(try closing and opening the shell repeatedly)
