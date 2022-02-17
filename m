From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot chroot to a different CPU architecture using `boot.binfmt.emulatedSystems`
Date: Thu, 17 Feb 2022 01:14:20 +0000
Message-ID: <160300.c1042470142@nixpkgs.nixlore.dev>
In-Reply-To: <160300@nixpkgs.nixlore.dev>
References: <160300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160300#issuecomment-1042470142
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

binfmt_misc has the F (fix binary) flag that preloads the emulator binary so it's always available even when the chroot doesn't have it, and it's [what Debian does](https://salsa.debian.org/qemu-team/qemu/-/blob/f0f56fc77fb3737b5d9f1908d4c987008fe528b8/debian/binfmt-install#L90) in their setup. However, this won't help in our current setup where we have a wrapper binary (or in our previous setup before #143060, a shell script).

We can look into patching our QEMU to recognize the P arguments directly and use static builds for binfmt.
