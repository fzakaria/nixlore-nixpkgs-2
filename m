From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Tue, 29 Nov 2022 20:25:19 +0000
Message-ID: <202526.c1331255230@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1331255230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (There's probably just this chicken-egg problem, according to the code in `nix-daemon.nix`.

Yes

I just discovered another problem: The gcc used in bootstrap stage0 is to old to know about x86_64-v2 (or znver2)


```
 ▶ nix log /nix/store/rc71dmi1y059z137pn4vgnf9mr90grvh-expand-response-params.drv
https://cache.nixos.org/vjvl14cl72pdf2vhkzkfz2l4sjzl7j94.narinfo
https://nix-community.cachix.org/vjvl14cl72pdf2vhkzkfz2l4sjzl7j94.narinfo
https://tum-dse.cachix.org/vjvl14cl72pdf2vhkzkfz2l4sjzl7j94.narinfo
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
cc1: error: bad value ('x86_64-v2') for '-march=' switch
cc1: note: valid arguments to '-march=' switch are: nocona core2 nehalem corei7 westmere sandybridge corei7-avx ivybridge core-avx-i haswell core-avx2 broadwell skylake skylake-avx512 cannonlake icelake-client icelake-server bonnell atom silvermont slm knl knm x86-64 eden-x2 nano nano-1000 nano-2000 nano-3000 nano-x2 eden-x4 nano-x4 k8 k8-sse3 opteron opteron-sse3 athlon64 athlon64-sse3 athlon-fx amdfam10 barcelona bdver1 bdver2 bdver3 bdver4 znver1 btver1 btver2 native; did you mean 'x86-64'?
```

I think we would need at least gcc11 in boostrapping. I also just discovered that x86-64-v1 is x86-64.

So what do we do now? Do we want to disable gcc.arch in boostrapping?

Or we set gcc.arch to westmere which should be very similar to x86_64-v2.
