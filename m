From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux: expose `KBUILD_IMAGE` as a property of the kernel
Date: Tue, 25 Jul 2023 01:47:27 +0000
Message-ID: <244706.r1544489920@nixpkgs.nixlore.dev>
In-Reply-To: <244706@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706#pullrequestreview-1544489920
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My goal here is to get rid of the "kernel's image install target" property that lives in lib/systems which makes few sense.

Okay, I see where you're going with this.

I support moving this out of `lib/systems`.  That's a great idea. :+1:

I don't think we'll ever get rid of it entirely (your PR moves it into a big `if-then-else` block in `manual-config.nix`).  I'm very much opposed to pretending we can wish it away without upstream's cooperation, because that's just another way of saying "we're gonna break everything that isn't the two most popular CPUs".  The Linux kernel build system is old and weird and crusty and totally custom -- they don't use autoconf or meson or even cmake; they invented their own thing.  They don't seem to accept "should be buildable on every architecture with the exact same sequence of commands" as a design goal, and unless they do I dont think we should assume that's possible.

#### Next steps

You've done a lot of good work here; can we scope this down to simply "move kernelTarget/installTarget out of `lib/systems` and into `linux/kernel`"?  I think that's an easily achievable short-term goal -- except for one problem, see next paragraph -- and once that part of the PR is merged there will be far less material left and it will be easier to focus on it and understand the consequences.

#### The "one problem"

Here's the one problem: #221707 broke the build on a bunch of non-top-two architectures, and some of them *still* haven't been fixed.  So we have no way to know if your PR causes additional breakage.  I find this to be a fairly absurd situation TBH.  We really can't merge additional refactorings without knowing if they break things or not.  I don't really know what to do here; I messaged @alyssais on IRC to ask what she thinks should be done about this and the reply I got was sort of a shrug and her saying she's taking some time off from nixpkgs.  So I really don't know what to do about this.
