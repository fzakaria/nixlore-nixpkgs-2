From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Fri, 09 Oct 2020 23:01:00 +0000
Message-ID: <97407.c706436396@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-706436396
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @vcunat I get a correct build for the same derivation on the rock64. I'm guessing @domenkozar used a large system to test @delroth 's patch when the core happened in ghc865Binary.happy? While it sounds like delroth tested on a small system like me and couldn't reproduce it.

It would be good to look at the core that was generated and compare binaries in the store with ones from the working machines to see if they were different, but I think that is difficult if the systems experiencing problems tend to be large and therefore shared remote-build systems?

A different option would be to try to fix the rts/numa in the 8.10.2Binary and hope the segfault related to things that were fixed in 8.10.1, etc..
