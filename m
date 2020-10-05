From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update GRUB to address recent CVE-2020-10713 BootHole security vulnerability (and more) - 29 Jul 2020
Date: Mon, 05 Oct 2020 06:20:15 +0000
Message-ID: <94224.c703422939@nixpkgs.nixlore.dev>
In-Reply-To: <94224@nixpkgs.nixlore.dev>
References: <94224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94224#issuecomment-703422939
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, and I don't think we should fix those issues. The patches are still buggy (see https://bugzilla.redhat.com/show_bug.cgi?id=1861977), this is bootloader (which is non-trivial to rollback), and the vulnerabilities have 0 impact without Secure Boot.

Specifically, those particular vulnerabilities require modifying `/boot` partition. Without Secure Boot support it's trivial to replace GRUB with malicious code - it's much easier than actually exploiting those vulnerabilities.

That's not to say GRUB cannot have vulnerabilities without Secure Boot, CVE-2009-4128 (fixed long time ago) is an actual vulnerability as it allows bypassing GRUB passwords without removing hard drive from a computer.
