From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virt-Manager: Can't use UEFI in QEMU
Date: Fri, 04 Nov 2022 19:30:28 +0000
Message-ID: <115996.c1304065948@nixpkgs.nixlore.dev>
In-Reply-To: <115996@nixpkgs.nixlore.dev>
References: <115996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115996#issuecomment-1304065948
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, `virtualisation.libvirtd.enable = true;` wasn't enough; after poking at the relevant source, I found that running `systemctl restart libvirtd-config` actually generated the symlink.  I suspect there's supposed to be a cleaner way to do this, but that works for me for now.
