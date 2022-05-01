From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEmu: virtiofsd prone to be garbage collected.
Date: Sun, 01 May 2022 09:30:52 +0000
Message-ID: <113172.c1114183820@nixpkgs.nixlore.dev>
In-Reply-To: <113172@nixpkgs.nixlore.dev>
References: <113172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113172#issuecomment-1114183820
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what `/run/libvirt/nix-emulators/` and `/run/libvirt/nix-helpers/` are for.
To have stable links in xml files which survive upgrades of `libvirt` and `qemu`, hibernation of guests, reboots of host, GCs and all of those interleaved.

Maintaining `<binary path='/run/current-system/sw/bin/virtiofsd' xattr='on'>` through all XML's seems ugly
