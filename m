From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Thu, 11 Nov 2021 21:44:30 +0000
Message-ID: <144253.c966647762@nixpkgs.nixlore.dev>
In-Reply-To: <144253@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#issuecomment-966647762
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get a few errors when building `pyscf`, even when single-threaded. The most alarming is `` ... File "/build/source/pyscf/gto/basis/parse_nwchem.py", line 219, in search_seg with open(basisfile, 'r') as fin: OSError: [errno 24] Too many open files '/build/source/pyscf/gto/basis/ano.dat'
> 
> Rank 1820 tests in 2536.987 s FAILED (SKIP=4, errors=6)

I am afraid I cannot reproduce any of those :neutral_face: I have it running now on all of my three different CPUs (i7-7700K, Xeon W2155 and the old Xeon E5420). Unfortunately I do not have access to others, such as the AMD Epyc machines of @markuskowa . But in general numerical effects this large are worrying. However, I don't see what we could change about it, except disabling those tests.

I am forcing the test to be always single core in the `preCheck` and the only parallel part is BLAS and FFT. Running them multi-core gives even less stable results.

Regarding your failing NWChem parser test; I suppose this might actually depend on how many other files you have open during your build? I don't think we can change this. `ulimit -n $LARGENUMBER` is not allowed and the number of open file handles would need to be set in the sysctl configuration. I've increased this number on my machines from the defaults some time ago.

Upstream builds with netlib BLAS in the CI apparently. I mean we could force `blas` to be `blas-reference`, but I guess this it not the way forward ...
