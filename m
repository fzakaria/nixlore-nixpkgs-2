From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] libGL: use headers from glvnd
Date: Mon, 05 Apr 2021 19:13:31 +0000
Message-ID: <118479.c813586306@nixpkgs.nixlore.dev>
In-Reply-To: <118479@nixpkgs.nixlore.dev>
References: <118479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118479#issuecomment-813586306
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, defaulting to generic headers instead of mesa's was on my wishlist long ago already, so I do like that &ndash; at least in principle, but the risks didn't seem high at a glance.  One advantage is that after that mesa will become relatively cheap to update normally (directly in nixpkgs master).  E.g. on top of your current PR a mesa update does:
```
$ ./maintainers/scripts/rebuild-amount.sh HEAD
Estimating rebuild amount by counting changed Hydra jobs.
   1386 x86_64-darwin
    725 x86_64-linux
```



> I'm happy for suggestions on how to better test this PR. Rebuilding almost all of nixpkgs locally is probably not feasible.

We can have a Hydra jobset for this branch.  I can set it up myself when you think it's a good moment.  I hope most issues would be visible as build failures.

> This was the easiest way to untangle the dependencies. The `xatracker.pc` file is the only one that contains references to both the dev output (because of the headers), and to the drivers output (because of the llvm dependency).

I still feel like missing something here.  Why do the packages retain (transitive) dependency to `.drivers` in case they don't need libxatracker?  If a package keeps _runtime_ reference to `foo.dev`, I'd typically consider it a mistake, though in some cases it may be hard to fix (/cc #118410).
