From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Fri, 30 Sep 2022 06:37:01 +0000
Message-ID: <170215.c1263167561@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1263167561
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's strange that no other package seems to be affected by this

`bpftools` comes from the kernel team, so it mixes the kernel's headers with glibc's userspace headers.  This is part of the problem.  The other tools that are disributed by the kernel team (like `kexec`) are nowhere near as complex as `bpf`.

> > Also, we have a NixOS installer now: #192672
 
> That's about an installer _image_?

Yes.

> I was confused for a bit because I was pretty sure nixos-install had always worked.

If by "always" you mean "since [April](https://github.com/NixOS/nixpkgs/pull/168199)"...
 
> I'm surprised the bootloader config works … I remember having to patch the generic-extlinux-compatible config generator to use absolute paths based on the /boot FS root because petitboot didn't deal with relative paths correctly (or does sdImage generate its own bootloader config?) …

https://github.com/amjoseph-nixpkgs/nixpkgs/blob/7f8841a85077d8bae508da4d73686c987c027a1e/nixos/modules/installer/sd-card/sd-image-powerpc64le.nix#L42
