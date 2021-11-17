From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config doesn't "respect" mount options
Date: Wed, 17 Nov 2021 10:24:15 +0000
Message-ID: <146177.c971438932@nixpkgs.nixlore.dev>
In-Reply-To: <146177@nixpkgs.nixlore.dev>
References: <146177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146177#issuecomment-971438932
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we should have ext4 as a best practice for `/boot` even with EFI being used in our manual but still make sure we flush the filesystem in our grub boot generator script. There are still some use cases where grub is inevitable (BIOS-only server, encrypted or mirrored /boot, some broken arm firmware).
