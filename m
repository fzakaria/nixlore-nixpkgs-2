From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix shell does not provide Alex, Happy to Cabal-Install
Date: Thu, 09 Jun 2022 04:06:09 +0000
Message-ID: <176887.c1150645086@nixpkgs.nixlore.dev>
In-Reply-To: <176887@nixpkgs.nixlore.dev>
References: <176887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176887#issuecomment-1150645086
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v2 insists that executables it needs are in the package db (so it can do constraint checking), while v1 is happy if a correctly named executable is in in PATH.

However, putting something in the package db also allows linking against the package’s library, meaning we can no longer separate build (»native«) and runtime dependencies which is a correctness issue in the case of cross compiling.

Not that you do need to use the v1 /sandbox/ nor build anything yourself.

> On 9. Jun 2022, at 03:12, Scott Santucci ***@***.***> wrote:
> 
> ﻿
> Thanks for looking into this!
> 
> I'd be interested to know what the pros and cons are of using v1-build in a Nix shell sandbox (does it try to build its own happy/alex or just get less picky about using Nix's, does it try to use a global package DB or still use the nix-provided one, etc.).
> 
> We're up to a few different workarounds, as another mentioned in some of these issues is to make the project dependent on Nix and simply remove the tools from the .cabal file, instead putting them in default.nix explicitly so they're provided but Cabal doesn't think it needs to be picky about them. So we have that, use of v1-, and nix-shell'ing the main derivation directly and then calling the phases rather than using cabal at all.
> 
> Looking over the issues, I also see a couple different proposals around fixing things. One is to add it to the package-db, if that even works for executables (though it's not really "correct" for them even if it works). Another is theoretically adding a new package-db equivalent for executables and then teaching Nix to use that. And another is input-output-hk/haskell.nix#839 (comment) though I don't understand that explanation very well (.conf files?).
> 
> This could also be affected in the future if Setup.hs goes away, a la haskell/cabal#7906 – I also wonder how that would impact use of a tool like BNFC, the discussion seems centered on integration of other package managers like Rust's.
> 
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> You are receiving this because you are on a team that was mentioned.
