From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: undeterministic info pages
Date: Thu, 04 May 2023 10:13:55 +0000
Message-ID: <229470.c1534475328@nixpkgs.nixlore.dev>
In-Reply-To: <229470@nixpkgs.nixlore.dev>
References: <229470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229470#issuecomment-1534475328
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `gcc` does quite a bit of relinking and file copying in the install phase. I would suggest keeping install phase parallel.

:+1:

> Changing makefiles might be complicated as it's a recursive makefile with different compiler frontends (`c++` and `fortran`). They ought to build and install independently (in parallel). On top of that `Makefile` regeneration requires autotools dependencies for `gcc` which makes bootstrap a bit trickier.

It seems the gcc sources already don't have a `gcc/Makefile`, so aren't we already (re)generating them?

> https://nixos.org/manual/nixpkgs/stable/#sec-gnu-info-setup might be a less invasive way to do it. And I think it's generic enough that could be implemented as a hook for more packages.

That's a good point. It seems the info files are *already* first generated into `<<NIX>>-x86_64-unknown-linux-musl-stage-static-gcc-12.2.0/share/info` and then somehow moved to `<<NIX>>-x86_64-unknown-linux-musl-stage-static-gcc-12.2.0-info/B/share/info` - it's not obvious to me where that happens, though?
