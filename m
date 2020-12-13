From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Initrd improvements
Date: Sun, 13 Dec 2020 19:54:51 +0000
Message-ID: <97145.c744059568@nixpkgs.nixlore.dev>
In-Reply-To: <97145@nixpkgs.nixlore.dev>
References: <97145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97145#issuecomment-744059568
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so it turns out that the boot menu generation scripts for grub do indeed generate a second, otherwise empty initramfs. How exactly grub passes multiple initramfses still remains unclear to me. Meanwhile, the systemd-boot scripts do pre-concatenate the files to a single initramfs. Both approaches seem to work generally, lz4 and grub is the only combination that doesn't seem to work.
