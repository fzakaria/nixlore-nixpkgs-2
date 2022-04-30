From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix rust nondeterminism
Date: Sat, 30 Apr 2022 12:43:07 +0000
Message-ID: <170981.c1113982675@nixpkgs.nixlore.dev>
In-Reply-To: <170981@nixpkgs.nixlore.dev>
References: <170981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170981#issuecomment-1113982675
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think rust guys are promising deterministic builds at any codegen level which is usually fine as long as the produced ABI is the same. AFAIU GHC has the same approach: you can get different binary by compiling 10 times with parallelism enabled but as long as it's producing same ABI, it's considered OK.

For example, I think for a while (maybe still) unstripped binaries contained local build-time paths.

So I'm actually unsure about this change: on one hand it does tend to make binary output more stable and in theory produces best runtime performance but on another hand, it makes compilations slow by default and goes against the precedent of using NIX_BUILD_CORES as a value to things like ghc -j or make -j, I think.

At the very least, I think we should at least not say it fixes a bug: there's no bug in principle though of course it's best if we can have compiler produce same output every time.
