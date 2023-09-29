From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Fri, 29 Sep 2023 15:30:23 +0000
Message-ID: <256417.rc1341512617@nixpkgs.nixlore.dev>
In-Reply-To: <256417.rc1339209800@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.rc1339209800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1341512617
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -203,22 +210,22 @@ rec {
> [...]
>        This speeds up the source filter function
>  
>      Note that this function is strict, it evaluates the entire tree
>  
>      Type: Path -> filesetTree -> filesetTree
>    */
> -  _simplifyTree = path: tree:
> +  _normaliseTreeFilter = path: tree:

Oh I was just checking the performance again, but was confused because it changed. Until I realised that you edited the code :). Though it's less efficient now:

```
Benchmarking expression toSource { root = ./.; fileset = ./.; }
Mean CPU time 0.109669 (σ = 0.00826011) for 10 runs is 104.26395649528446% (σ = 10.231057763965339%) of the old value 0.105184 (σ = 0.00661567)
Statistic .envs.elements (364517) is 186.9279% (+169513) of the old value 195004
Statistic .envs.number (239705) is 127.2407% (+51318) of the old value 188387
Statistic .gc.totalBytes (24858208) is 124.9268% (+4960000) of the old value 19898208
Statistic .list.elements (113956) is 110.5875% (+10910) of the old value 103046
Statistic .nrFunctionCalls (205446) is 125.6857% (+41986) of the old value 163460
Statistic .nrLookups (57647) is 263.4809% (+35768) of the old value 21879
Statistic .nrPrimOpCalls (158799) is 100.9908% (+1558) of the old value 157241
Statistic .nrThunks (170571) is 137.6638% (+46667) of the old value 123904
Statistic .sets.elements (63906) is 240.5012% (+37334) of the old value 26572
Statistic .sets.number (16112) is 438.8994% (+12441) of the old value 3671
Statistic .symbols.number (989) is 101.4358% (+14) of the old value 975
Statistic .values.number (310985) is 117.6556% (+46667) of the old value 264318
12 stats differ between the current tree and HEAD
```

25% more memory usage. I think that's too much just for cleaner code.

Additionally, in case https://github.com/NixOS/nix/issues/8820 gets implemented, the `_normaliseTreeFilter` function wouldn't be necessary anymore, at which point we wouldn't need this internal abstraction either.
