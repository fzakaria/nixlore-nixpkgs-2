From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: use libgcc from pkgsHostHost
Date: Sun, 22 Oct 2023 10:16:38 +0000
Message-ID: <259964.r1691406235@nixpkgs.nixlore.dev>
In-Reply-To: <259964@nixpkgs.nixlore.dev>
References: <259964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259964#pullrequestreview-1691406235
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch!

But do we really need to rename the parameter here?  The diff is much smaller without the rename from `libgcc` to `libgccHostHost`.

> It's unlikely that buildPackages.glibc needs anything to do with the target

Indeed.  Although a more direct fix might be to simply define the top-level `libgcc` to be `if host!=target then pkgsHostHost.libgcc else callPackage ...` to fix the problem at the source.

I have general feeling that there is a whole class of packages (the overwhelming majority) where this sort of thing ought to be done, because the package has no meaningful notion of "target platform".  In fact in the long run I think that ought to be the default, and packages ought to have to declare that they have a meaningful target platform in order to *avoid* this behavior.  But I digress...

> This fixes cross compilation from musl to glibc.

Could you let me know the attrname you use as a reproducer test for this bug?  It would make a nice addition to `tests.cross.sanity`, which is my collection of cross-compilation smoke tests (since we *still* don't have meaningful CI for the vast majority of cross compilation configurations).  You seem to come across a lot of these interesting corner cases; don't hesitate to add them there if you think there isn't any existing coverage.
