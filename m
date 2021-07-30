From: "codelamb" <codelamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iso-image: Fix issues with UEFI installer image
Date: Fri, 30 Jul 2021 08:40:02 +0000
Message-ID: <124076.c889737375@nixpkgs.nixlore.dev>
In-Reply-To: <124076@nixpkgs.nixlore.dev>
References: <124076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124076#issuecomment-889737375
X-GitHub-Login: codelamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have noticed that  iso-image plasma5-20.09.2538.0cfd08f4881-x86_64-linux.iso  probably lacks tools for dealing with fat32 filesystems. I had issues installing Nixos 21.05 on Samsung NP530U4E. System was damaged while upgrading from 20.03 to 21.05, giving the error "unable to build, disc was probably full" (quoting from memory, sorry). After trying to reinstall from USB got the same error message. Gparted was showing error message, that system lacks tools to deal with fat32 filesystems.I assume that  nixos-install was probably unable to detect fat32 boot partition and was assuming that disk is full. I was strictly following [official manual for UEFI systems](https://nixos.org/manual/nixos/stable/index.html#sec-installation-partitioning-UEFI). I was able to install Nixos only after manual installation of mtools with `nix-env -f '<nixpkgs>' -iA mtools`. Just in case I have also declared mtools in configuration.nix
