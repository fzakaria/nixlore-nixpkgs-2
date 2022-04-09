From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sip: ./fix-manylinux-version.patch powerpc64le->ppc64le
Date: Sat, 09 Apr 2022 23:26:47 +0000
Message-ID: <168053.c1094140676@nixpkgs.nixlore.dev>
In-Reply-To: <168053@nixpkgs.nixlore.dev>
References: <168053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168053#issuecomment-1094140676
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I found [an issue](https://github.com/pypa/manylinux/issues/687) which suggests that ppc64le vs. powerpc64le depends on what the distro decides.
> 
> My reading is that the [PEP600 standard adopted the architecture names that Fedora was using in 2014](https://github.com/pypa/manylinux/issues/687#issuecomment-666362947).
> 
> Since 2014, Fedora may or may not have switched to the binutils/gcc/autoconf name `powerpc64el` (which is stable and does not change over time). I don't think this is relevant unless PEP600 is updated or superseded. The fact that PEP600 copied Fedora at the time it was written shouldn't imply that whenever Fedora changes their policy it retroactively changes the PEP600 standard, should it?

The thing is, that comment seems to be a Fedora maintainer suggesting that they regret the choice of `ppc64le` and will change their Python to use `powerpc64le`, with the steps outlined at the end. I am not sure if that ever took place. I agree that it seems weird to change the interpretation of PEP600, but that seems to be what they want to do. I can't find any indication that it was ever revised.

To be clear, what exactly is the problem you see on your system? Theoretically, if your Python reports itself as `powerpc64le`, then sip with that patch should create a plain `manylinux` wheel with that tag instead of trying to create a `manylinux2014` wheel, which pip should be happy to install and Python itself should be happy to find the .so for. But you said in some way your Python still calls itself `ppc64le`?

I wonder if it would best to simply patch sip's `manylinux` option to be False by default, or in all cases, as presumably people are not using NixOS's sip to build wheels for other Pythons and it seems they are fraught with uncertainty. In approximately 100% of cases, NixOS users will build wheels for the exact same Python and ambient libraries they will install them in. Is it even valid to call a NixOS-built wheel `manylinux`, as I think it would link against libraries that are too new, and in fact won't be available on any other distro at all (by path at least)?
