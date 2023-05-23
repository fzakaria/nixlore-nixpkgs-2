From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: strip kernel to avoid reference cycles
Date: Tue, 23 May 2023 18:25:09 +0000
Message-ID: <228018.c1559940422@nixpkgs.nixlore.dev>
In-Reply-To: <228018@nixpkgs.nixlore.dev>
References: <228018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228018#issuecomment-1559940422
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Originally posted [here](https://github.com/NixOS/nixpkgs/issues/224694#issuecomment-1559919474) by mistake.)

I've done some investigation of my own.  Here are the results:

## PowerPC

PowerPC ends up with two sets of references.  One is from kexec purgatory, and is probably an oversight.  I expect I could upstream a patch to fix this, like I recently did for x86 and RISC-V[^1].  The other is from the VDSO.  Unlike every other architecture, PowerPC deliberately uses a non-stripped vdso, apparently because it made perf traces nicer.  So unless things I've changed there (I'll try to have a look — it seems a bit strange that PowerPC would be special here), we won't be able to get the kernel build system to give us a reference-free PowerPC image.  So even though I don't like it, ack to stripping manually on PowerPC.

[^1]: the only thing getting in the way here is that it's a bit annoying to test, because our kexec test is [currently broken](https://github.com/NixOS/nixpkgs/pull/207039#issuecomment-1555289200).  cc @RaitoBezarius.

## MIPS

MIPS offers vmlinux, vmlinuz, and uImage.  vmlinuz and uImage should both be reference-free, but I don't know enough about how MIPS boots to know whether either of those would be sensible default targets.  I'd appreciate your insight here.  If it's not feasible to change to either of those images, then we probably have to strip manually on MIPS too.
