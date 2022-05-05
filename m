From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve the minizinc and minizincide package
Date: Thu, 05 May 2022 00:27:56 +0000
Message-ID: <104409.c1118056217@nixpkgs.nixlore.dev>
In-Reply-To: <104409@nixpkgs.nixlore.dev>
References: <104409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104409#issuecomment-1118056217
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As currently built in nixpkgs, minizinc can't solve anything. It looks like it might work if I installed one of the non-free solvers. But nixpkgs has both cbc and gecode, so I think minizinc ought to just be built with support for those. As far as I can tell this requires having them available at build time.

So I think minizinc's derivation ought to include `buildInputs = [ cbc zlib gecode ];`. (Its cbc support requires zlib to be available too.) Is there some reason not to?

There's currently a problem with gecode though: minizinc currently depends on version 6.3, which as far as I understand is not released yet. I suppose adding it to the build inputs is sort of harmless, in that minizinc still builds without it, and someday when there's a new gecode release minizinc will get automatically rebuilt with support for it.
