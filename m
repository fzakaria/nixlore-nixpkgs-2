From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 19 Jan 2021 11:22:33 +0000
Message-ID: <100655.c762779674@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-762779674
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When copying the provider's ld.so, look in a path with the arch tuple, like /lib/i386-linux-gnu/ld-linux.so.2

I'm pretty sure that this part isn't right. The interoperable paths from https://sourceware.org/glibc/wiki/ABIList are `/lib/ld-linux.so.2` for i386, and `/lib64/ld-linux-x86-64.so.2` for x86_64. They can be real files or they can be a symlink to the path that a particular distro prefers (for example on Debian the real file is indeed in `/lib/i386-linux-gnu`, and `/lib/ld-linux.so.2` is just a symlink) but they must exist, and they must point to the correct word size of ld.so.

This is not my choice or my opinion, because this is not something that the Steam Runtime, or Debian, or NixOS, or any other downstream distribution gets to choose: it comes from glibc. Any distribution that uses the same ld.so path is at least somewhat interoperable, and any distribution that does not use the same ld.so path is not going to interoperate. If you aim to interoperate with portable binaries like the ones from Steam, then you must provide that ld.so path. Sorry, this is not really negotiable. We can accommodate some variations between distributions, but as a baseline to start from, we need to be able to run a basic ELF binary.

If providing `/lib/ld-linux.so.2` and `/lib64/ld-linux-x86-64.so.2` in the normal NixOS environment is unacceptable because of NixOS design considerations, then NixOS is unsuitable for running third-party binaries directly in the host system, and you will have to run them in a container or chroot. The easiest ways will likely be to either use `bwrap` directly, or use Flatpak. At the moment, Steam packaged as a Flatpak app is unable to start pressure-vessel containers, but I am currently working on making this possible (a prototype has already worked, I'm now looking into getting it to a mergeable quality).

> I imagine this could be a problem for other distros as well, if they swap lib and lib64 with lib32 and lib

Arch Linux is probably the most prominent example of a distribution that does this. Even on Arch Linux, the i386 dynamic linker is  `/lib/ld-linux.so.2` and the x86_64 dynamic linker is `/lib64/ld-linux-x86-64.so.2`.
