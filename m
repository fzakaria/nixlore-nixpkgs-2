From: "Hello71" <Hello71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musl as default instead of glibc
Date: Fri, 12 Jun 2020 19:23:08 +0000
Message-ID: <90147.c643445040@nixpkgs.nixlore.dev>
In-Reply-To: <90147@nixpkgs.nixlore.dev>
References: <90147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90147#issuecomment-643445040
X-GitHub-Login: Hello71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What mitigations does musl offer to protect users from malicious input attempting to corrupt their processes' heaps? Without this information, we can't tell if switching to musl is a security regression or not.
> 
> To determine the level of robustness between the glibc and musl malloc implementations, I constructed the following (rough) metric.
> 
> I searched through each implementation's malloc.c file to see how many error conditions will lead to an immediate abort. The results:
> 
> musl-1.2.0:
> (4 results)
> 
> glibc-2.31:
> (37 results)
> 
> Admittedly, this is not a perfect metric, because the glibc malloc is more complicated, has a fastpath and slower paths, etc. But in general it seems like glibc is being much more careful.
> 
> I think sticking with glibc is the smarter decision from a security perspective.

musl 1.2.0 malloc.c: 548 lines
glibc 2.31 malloc.c: 5610 lines

musl asserts per line: .007299
glibc asserts per line: .006595

therefore, musl is more secure.
