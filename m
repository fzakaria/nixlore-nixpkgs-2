From: "zzywysm" <zzywysm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musl as default instead of glibc
Date: Thu, 11 Jun 2020 18:29:59 +0000
Message-ID: <90147.c642856830@nixpkgs.nixlore.dev>
In-Reply-To: <90147@nixpkgs.nixlore.dev>
References: <90147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90147#issuecomment-642856830
X-GitHub-Login: zzywysm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What mitigations does musl offer to protect users from malicious input attempting to corrupt their processes' heaps? Without this information, we can't tell if switching to musl is a security regression or not.

To determine the level of robustness between the glibc and musl malloc implementations, I constructed the following (rough) metric.

I searched through each implementation's malloc.c file to see how many error conditions will lead to an immediate abort.  The results:

musl-1.2.0:
src/malloc/malloc.c:388: 		if (extra & 1) a_crash();
src/malloc/malloc.c:406: 	if (next->psize != self->csize) a_crash();
src/malloc/malloc.c:450: 	if (next->psize != self->csize) a_crash();
src/malloc/malloc.c:515: 	if (extra & 1) a_crash();
(4 results)

glibc-2.31:
malloc/malloc.c:1454:     malloc_printerr ("corrupted size vs. prev_size");
malloc/malloc.c:1460:     malloc_printerr ("corrupted double-linked list");
malloc/malloc.c:1468: 	malloc_printerr ("corrupted double-linked list (not small)");
malloc/malloc.c:2537: 	    malloc_printerr ("break adjusted to free malloc space");
malloc/malloc.c:2830:     malloc_printerr ("munmap_chunk(): invalid pointer");
malloc/malloc.c:2858:     malloc_printerr("mremap_chunk(): invalid pointer");
malloc/malloc.c:3175:       malloc_printerr ("realloc(): invalid pointer");
malloc/malloc.c:3594: 		malloc_printerr ("malloc(): memory corruption (fast)");
malloc/malloc.c:3644: 	    malloc_printerr ("malloc(): smallbin double linked list corrupted");
malloc/malloc.c:3736:             malloc_printerr ("malloc(): invalid size (unsorted)");
malloc/malloc.c:3739:             malloc_printerr ("malloc(): invalid next size (unsorted)");
malloc/malloc.c:3741:             malloc_printerr ("malloc(): mismatching next->prev_size (unsorted)");
malloc/malloc.c:3744:             malloc_printerr ("malloc(): unsorted double linked list corrupted");
malloc/malloc.c:3746:             malloc_printerr ("malloc(): invalid next->prev_inuse (unsorted)");
malloc/malloc.c:3786:             malloc_printerr ("malloc(): corrupted unsorted chunks 3");
malloc/malloc.c:3868:                             malloc_printerr ("malloc(): largebin double linked list corrupted (nextsize)");
malloc/malloc.c:3874:                         malloc_printerr ("malloc(): largebin double linked list corrupted (bk)");
malloc/malloc.c:3957: 		    malloc_printerr ("malloc(): corrupted unsorted chunks");
malloc/malloc.c:4061: 		    malloc_printerr ("malloc(): corrupted unsorted chunks 2");
malloc/malloc.c:4107:         malloc_printerr ("malloc(): corrupted top size");
malloc/malloc.c:4173:     malloc_printerr ("free(): invalid pointer");
malloc/malloc.c:4177:     malloc_printerr ("free(): invalid size");
malloc/malloc.c:4201: 		malloc_printerr ("free(): double free detected in tcache 2");
malloc/malloc.c:4249: 	  malloc_printerr ("free(): invalid next size (fast)");
malloc/malloc.c:4266: 	  malloc_printerr ("double free or corruption (fasttop)");
malloc/malloc.c:4276: 	    malloc_printerr ("double free or corruption (fasttop)");
malloc/malloc.c:4288:       malloc_printerr ("invalid fastbin entry (free)");
malloc/malloc.c:4309:       malloc_printerr ("double free or corruption (top)");
malloc/malloc.c:4314: 	malloc_printerr ("double free or corruption (out)");
malloc/malloc.c:4317:       malloc_printerr ("double free or corruption (!prev)");
malloc/malloc.c:4322:       malloc_printerr ("free(): invalid next size (normal)");
malloc/malloc.c:4332:         malloc_printerr ("corrupted size vs. prev_size while consolidating");
malloc/malloc.c:4356: 	malloc_printerr ("free(): corrupted unsorted chunks");
malloc/malloc.c:4477: 	    malloc_printerr ("malloc_consolidate(): invalid chunk size");
malloc/malloc.c:4493: 	    malloc_printerr ("corrupted size vs. prev_size in fastbins");
malloc/malloc.c:4553:     malloc_printerr ("realloc(): invalid old size");
malloc/malloc.c:4564:     malloc_printerr ("realloc(): invalid next size");
(37 results)

Admittedly, this is not a perfect metric, because the glibc malloc is more complicated, has a fastpath and slower paths, etc.  But in general it seems like glibc is being much more careful.

I think sticking with glibc is the smarter decision from a security perspective.
