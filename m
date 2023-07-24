From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux: expose `KBUILD_IMAGE` as a property of the kernel
Date: Mon, 24 Jul 2023 23:03:14 +0000
Message-ID: <244706.c1648737561@nixpkgs.nixlore.dev>
In-Reply-To: <244706@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706#issuecomment-1648737561
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Nowadays, most architectures supports `KBUILD_IMAGE` which is
> > set by the architecture-specific Makefile or can be overriden by the user
> 
> This is not true, a lot of them don't.
> 
> Please don't do this.
> 
> Our kernel builds got broken on both mips64 and powerpc64 by this:
> 
> * [linuxManualConfig: install GDB scripts #221707](https://github.com/NixOS/nixpkgs/pull/221707)
> 
> And they're _still_ broken on PowerPC. [f521f46](https://github.com/NixOS/nixpkgs/commit/f521f4613355f8628fe378dad4c41d3fd8886966) was merged two days afterwards and makes reverting anything before it massive pain because it was such a huge change.
> 
> More "works on aarch64 and x86" yolo-merges to our kernel builder make this worse.
> 
> First we need to get back to actually having a working kernel expression for the major architectures. Right now we can't even tell if this breaks them _because they aren't building in the first place_.

To be fair, we discussed this with @alyssais and it made sense to have this (because of what I am saying on the lib/systems stuff later on.)

I'm fine with trying our best to not break other architectures, but we have to get a design goal here and I think it's hard if we cannot communicate actively in development channels… :P.

Let's go back to design board I guess now.

My goal here is to get rid of the "kernel's image install target" property that lives in lib/systems which makes few sense.

Kernel image install target should be a property of the kernel itself, because not all kernels supports: whateverImage.
Also, kernel can be configured to support extra targets, e.g. EFI_ZBOOT can give you compressed kernels on EFI-enabled architectures.

In this situation, KBUILD_IMAGE gives us a reliable for the consumer to provide the desired image. Install targets are still available if you read the diff, albeit, they are explicitly marked as legacy.

Is it sufficient to make them non-legacy and let them co-exist?
