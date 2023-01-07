From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aarch64: enable rebootstrap, upgrade to gcc11
Date: Sat, 07 Jan 2023 12:11:16 +0000
Message-ID: <209462.c1374460411@nixpkgs.nixlore.dev>
In-Reply-To: <209462@nixpkgs.nixlore.dev>
References: <209462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209462#issuecomment-1374460411
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this seems to add a rebuild of all bootstrap tools

**Only on aarch64.**

> (including much more than gcc).

Not really; most of it is stuff that gcc already depends on.  Especially if you measure by build time (which is what matters) rather than package count.  Basically it's just `busybox`.

> You considered adding one gcc rebuild too heavy

No, you are misrepresenting my position there.  Both this PR and #209063 are temporary fixes; either way they get reverted down the line when we implement the proper fix by making `gcc.stage1` its own derivation.

The difference is that this PR is [a two-line change](https://github.com/NixOS/nixpkgs/pull/209462/commits/74c10bb9ed26e4d5b69013ab8f6e4f92e0508601), trivial to revert.  Its parent PR, #209459, is independently useful, and in any event doesn't muck around with the internals of the stdenv stages.  No technical debt.

> I'd consider relatively simple update of bootstrap tools for aarch64-linux.

That works too.
