From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Thu, 02 Dec 2021 10:12:05 +0000
Message-ID: <144253.c984482703@nixpkgs.nixlore.dev>
In-Reply-To: <144253@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#issuecomment-984482703
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to figure out what's going on in the code there. The nwchem basis parser opens a file for each atom (or at least element) for each basis set, but it does so safely in a bracket pattern and closes them immediately. So there is no apparent reason why especially the nwchem basis set parser (with which one of the hydra jobs fails) should have too many open files. I've no idea why this is not working on Hydra and for [this](https://github.com/NixOS/nixpkgs/pull/144253#pullrequestreview-803917750) build. 

The other Hydra jobs fails with numerical issues (huge ones), which very much looks like some faulty behaviour with respect to BLAS/LAPACK - numpy interaction or something like this. I still can't reproduce any of these errors on any of my Intel machines. Hydra has some AMD Epyc instances, correct? I've also built with mkl as the blas and lapack provider for all packages (global overlay) and can also not reproduce any of the errors with MKL. 
@markuskowa , could you try building on your AMD machines with MKL for everything just once? 
I've also tried to use `blas-reference` and `lapack-reference` (this is what upstream does) but numpy refuses to build with those, due to an attribute conflict in its derivation.

If MKL also does not solve the problem I will open an issue upstream and try to get an idea from the developers.
