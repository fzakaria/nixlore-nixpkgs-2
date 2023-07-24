From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux: expose `KBUILD_IMAGE` as a property of the kernel
Date: Mon, 24 Jul 2023 04:20:47 +0000
Message-ID: <244706.r1542636681@nixpkgs.nixlore.dev>
In-Reply-To: <244706@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706#pullrequestreview-1542636681
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Nowadays, most architectures supports `KBUILD_IMAGE` which is
> set by the architecture-specific Makefile or can be overriden by the user

This is not true, a lot of them don't.

Please don't do this.

Our kernel builds got broken on both mips64 and powerpc64 by this:

- https://github.com/NixOS/nixpkgs/pull/221707

And they're *still* broken on PowerPC.  f521f4613355f8628fe378dad4c41d3fd8886966 was merged two days afterwards and makes reverting anything before it massive pain because it was such a huge change.

More "works on aarch64 and x86" yolo-merges to our kernel builder make this worse.

First we need to get back to actually having a working kernel expression for the major architectures.  Right now we can't even tell if this breaks them *because they aren't building in the first place*.
