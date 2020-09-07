From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Purity checking should accept $TMP and not just /tmp
Date: Mon, 07 Sep 2020 17:34:39 +0000
Message-ID: <93560.c688449899@nixpkgs.nixlore.dev>
In-Reply-To: <93560@nixpkgs.nixlore.dev>
References: <93560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93560#issuecomment-688449899
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has some unpleasant consequences (in addition to breaking Darwin stdenv). In usual sandboxed builds we have `TMP=/build`, i.e. this check started firing by this PR. Various configure-like scripts want to detect stuff by compiling temporary files and they started now getting errors like `impure path '/build/foo' used in link`. Previously we "only" had checks that `/build` is not referenced _in the final output_, which really fit the use cases much better.
> 
> So far I don't know how frequent the Linux regressions are; most of them should be [among this list](https://hydra.nixos.org/eval/1611935?filter=&compare=1611889&full=#tabs-now-fail); I just worked around the `libbpf` regression and I glimpsed e.g. `dmd`. @worldofpeace: I'd probably prefer not to have this PR at all in 20.09 (which is about to start stabilization now), as it will be adding even more stuff to fix before the approaching release (and ATM I'm not yet really convinced that the PR is a good idea).

Sounds correct to me. Has this been already reverted?
