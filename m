From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Sat, 10 Oct 2020 11:22:07 +0000
Message-ID: <97407.c706533216@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-706533216
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat The rock64 has a 4k page size which I think is normal in nixos aarch64 kernels, so I think small machines of both page sizes have not hit the later runtime segfault.

Since set-rpath has always had the issue, I think something like a kernel change in linking/memory mapping for NUMA on aarch64 can be a single root cause and explain both finally seeing the rpath issue and other problems not caused by patchelf, i.e. things like @angerman brought up in his note (b).

I think the best thing to do at this point is to compare the actual binaries from the working and non-working with things like `eu-readelf -S` to see if these different systems somehow get different ghc binaries, helper binaries already compiled by ghc like Setup, or can not run the same binary. I don't see a way for me to request nar archives from the community server without ssh access so I've requested access (I don't think there's much point in my creating a workaround if I don't test it on large systems similar to hydra anyway.)
