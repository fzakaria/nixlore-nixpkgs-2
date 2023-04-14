From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Fri, 14 Apr 2023 17:23:36 +0000
Message-ID: <225191.c1508990366@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1508990366
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are these older coreboot versions being maintained?

NB: this is the open source version of "[have you stopped beating your dog](https://en.wikipedia.org/wiki/Loaded_question)?"

Briefly: non-UEFI bootloaders don't have an API; they aren't part of an ecosystem.  They do one simple job and get out of the way -- like your keyboard's firmware, which is probably unmaintained too (if it isn't `pkgs.qmk`).

> but I'm not sure we want to commit to indefinitely maintaining every package that happens to be required by an old, static version of Coreboot.

This is totally valid and reasonable objection.

But I really think that this is a GNAT-specific problem, not a coreboot problem.  The problem isn't needing an old toolchain, the problem is that *the old toolchain can't be built by a **new** toolchain*.

> we have a policy of cleaning up old compilers

*... if they can't be built by the latest gcc*.  We still ship `gcc-6` and `gcc-arm-embedded-6`.

> What would it take to update their required gnat version?

@tlaurion has anybody tried backporting the libgfxinit (the only gnat-using part of coreboot) from a recent coreboot back to 4.11?  Since it's written in a completely different language (Ada) than the rest of coreboot (C) the interfaces should be well-defined.

Side tangent about coreboot-4.11 maintenance branches
One of the headaches here is that although upstream has a branch for 4.11 they don't seem to be accepting patches to it (two commits in the last two years even though many people are working on this branch).  I have several small, useful, and easily-reviewable bugfixes that I would like to submit when I finally upgrade from 4.9 to 4.11 (which is the terminal version for non-IntelME/AmdPSP hardware).  I don't really know where to submit them.  Dasharo's fork is sort of a mass-rewrite so they don't apply (and switching to that is too much of a leap for me right now).
