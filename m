From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: fix cross compilation
Date: Tue, 23 Mar 2021 12:31:12 +0000
Message-ID: <109636.c804864591@nixpkgs.nixlore.dev>
In-Reply-To: <109636@nixpkgs.nixlore.dev>
References: <109636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109636#issuecomment-804864591
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found all tools that need to be prefixed with `buildPackages`, because they need to run at build time.

The following works on Darwin with this patch:
* I can successfully cross compile a Linux `initrd` on Darwin. (It also runs correctly inside QEMU on Darwin.)
* I can successfully cross-evaluate the derivations for the Linux distribution’s disk images (both RPM and dpkg). I cannot build these derivations yet, because of other roadblocks.

Because `buildPackages` should be equal to `pkgs` on Linux, I would not expect any impact there. Please comment.
