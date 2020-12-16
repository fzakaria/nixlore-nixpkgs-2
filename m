From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Wed, 16 Dec 2020 13:26:41 +0000
Message-ID: <105777.c746283974@nixpkgs.nixlore.dev>
In-Reply-To: <105777@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#issuecomment-746283974
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>the initrd filesize matters more, since we don't want to fill up the boot partition.

Okay, that is fine.

>If you have a config where 14ms would be a significant part of the boot process, I'd love to see it.

Just so you understand the rational for my personal choice of using lz4: EFI system partitions are typically 260 MiB, so I would rather have the performance improvement over size on my system.

>>You're always free to change the boot.initrd.compression setting for your own setup

>Actually, I don't think you are; that's an internal option. I don't see much reason for it should stay one though.

https://github.com/NixOS/nixpkgs/pull/97145
