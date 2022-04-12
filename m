From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Tue, 12 Apr 2022 20:57:34 +0000
Message-ID: <168213.c1097210087@nixpkgs.nixlore.dev>
In-Reply-To: <168213@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1097210087
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This still means that you have to _keep_ it working, check for regressions, maintain or add platform specific workarounds, …

In nixpkgs, merging architectural conditionals definitely does not imply that level of support.

About half of the work it took me to get nixpkgs working on powerpc64le was already committed before I started.  I'm really glad that stuff was allowed in, even though it didn't amount to working support.  It made the size of my task much more manageable.

> and probably also keeping expectations low until we know we can pull it off

I agree with this, and would say that this is already effectively the unwritten policy for nixpkgs.  Anything I find that works on anything other than `{x86_64,aarch64}-linux` I consider to be an unexpected bonus!

> It's often difficult to tell whether it is still necessary after an update

This is an excellent point, and since about two weeks ago I've begun being very careful to clearly state "this can be removed when..." anywhere I add architecture-specific code that isn't part of a Rosetta Stone.  [Here](https://github.com/NixOS/nixpkgs/pull/161162/files#diff-2828f66a476875b1160e3c241960db085c2a3933211cc187bcd1fb456fb95e7fR120) is one example.  In #166879 I went so far as to [have the workaround automatically insist on itself being removed as soon as it is no longer necessary](https://github.com/NixOS/nixpkgs/pull/166879/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22R196).

So yes, I agree, and I would definitely support some kind of official policy that any architecture-specific code other than a Rosetta Stone entry or a bootstrap tarball hash must clearly explain under what conditions it can be removed, and checking those conditions shouldn't require access to hardware.  That would be a good policy to have.

> but due to this hype

:)

> Sadly on classic powerpc big endian it seems, don't remember whether you wanted to tackle that.

Well, next on my list after powerpc64le is big-endian mips64.  I've heard that big-endian is a real headache because so much open source software is developed on little-endian hardware.

If that turns out to be not so bad I can look at big-endian powerpc.  What kinds of powerpc systems are commonly operated in big-endian mode?  I don't remember when powerpc became dual-endian, but I think it was quite a while ago, wasn't it?  Do people run them big-endian due to needing a big-endian kernel for some reason?
