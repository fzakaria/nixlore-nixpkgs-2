From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Sat, 10 Oct 2020 16:26:19 +0000
Message-ID: <97407.c706574798@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-706574798
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @vcunat the only difference in ky2g..  seems to be the order things were added to the package.cache, which I hope doesn't matter.

Looking at the HsColour, I think it builds twice as a ghc865Binary and is exactly the same except the second time can call itself to print out the warnings in color, etc.. From the derivation in your output, I think it was building the second which might mean the problem is that the first copy was stripped.

Can you check that you have:
rmwamr0wx3hm2v9wi3si6bmxkjzc9gga-hscolour-1.24.4
but not:
vi594cv9f7gi3jl9pf4z3nqq7fzax8pw-hscolour-1.24.4

And if so add rmw..hscolour to cachix?
Thanks
