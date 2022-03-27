From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Sun, 27 Mar 2022 07:49:25 +0000
Message-ID: <161098.c1079875096@nixpkgs.nixlore.dev>
In-Reply-To: <161098@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#issuecomment-1079875096
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(this relates to `pkgs/os-specific/linux/microcode`, not this PR)
Also: x86_64 processors have microcode, and nearly all of them need microcode updates due to the whole Foreshadow-Meltdown-Spectre fiasco.  These microcode updates are not even remotely open source.  Nobody not under NDA has much of an idea what the source code would even look like!

https://www.kernel.org/doc/html/latest/x86/microcode.html

These microcode blobs are definitely `binaryNativeCode` under the current definitions -- as or more dangerous from a security perspective than any other CPU binary.

Since such a huge portion of the current installed base of CPUs needs these blobs, it will probably drive most nixpkgs/nixos users to just set `NIXPKGS_ALLOW_NONSOURCE=1`, promptly nullifying the benefits of this feature.

You might want to consider adding a category `binaryCpuMicrocode`:

> CPU microcode, provided and cryptographically signed by the CPU manufacturer.

...and a corresponding `NIXPKGS_ALLOW_NONSOURCE=microcode` to allow only this one particular kind of blob and no other (without having to write a custom `allowNonSourcePredicate`, which new users are unlikely to do).  Intel has been signing their microcode since 1995 and AMD has been signing since 2005 ([the K8 and K10 were the last unsigned-microcode chips](https://www.usenix.org/system/files/conference/usenixsecurity17/sec17-koppe.pdf)).

I further suggest that when rejecting a package due to the presence of `binaryCpuMicrocode`, the rejection message should suggest that the user set `NIXPKGS_ALLOW_NONSOURCE=microcode` rather than suggesting `NIXPKGS_ALLOW_NONSOURCE=1`.

Fortunately ARM, MIPS, and PowerPC chips don't need any of this stuff; all they have is chickenbits (and POWER9 actually documents what the chickenbits *do*!)
