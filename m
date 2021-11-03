From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: 2.2.7 -> 2.3.0
Date: Wed, 03 Nov 2021 23:26:49 +0000
Message-ID: <144557.c960291620@nixpkgs.nixlore.dev>
In-Reply-To: <144557@nixpkgs.nixlore.dev>
References: <144557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144557#issuecomment-960291620
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the resault of running `quickemu --vm nixos-plasma5-21.05.conf` built off this PR. 
```
Quickemu 2.3.0 using /nix/store/z50v54v0g377s030cmqcd8v5584rvpx6-qemu-6.1.0/bin/qemu-system-x86_64 v6.1.0
 - Host:     "NixOS 21.11 (Porcupine)" running Linux 5.14 (SpaceBusOS)
 - CPU:      11th Gen Intel(R) Core(TM) i7-1165G7 @ 2.80GHz
 - CPU VM:   1 Socket(s), 2 Core(s), 2 Thread(s), 8G RAM
ERROR! EFI boot requested but no EFI firmware found.
       Please install OVMF firmware.
```
This is because Quickemu does not know where the path for OVMF is on NixOS. However, after adding that variable, Quickemu is unable to copy OVFM firmware from the Nix store, due to Nix privilege protections. I am working upstream to fix the issue, but am currently not sure of a solution, and if anyone has any ideas, pleas leave a comment.
