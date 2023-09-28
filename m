From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Thu, 28 Sep 2023 00:28:18 +0000
Message-ID: <256417.rc1339372769@nixpkgs.nixlore.dev>
In-Reply-To: <256417.rc1339209800@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.rc1339209800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1339372769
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

Nice! Performance is really the main reason though, running `./benchmark HEAD` with this change:

```
Benchmarking expression toSource { root = ./.; fileset = ./.; }
Mean CPU time 0.070476 (σ = 0.0035255) for 10 runs is 103.50068950527445% (σ = 6.396296936915695%) of the old value 0.0680923 (σ = 0.00247089)
Statistic .envs.elements (313193) is 160.6085% (+118189) of the old value 195004
Statistic .envs.number (219488) is 116.5091% (+31101) of the old value 188387
Statistic .gc.totalBytes (21491904) is 108.0092% (+1593696) of the old value 19898208
Statistic .nrFunctionCalls (194560) is 119.0260% (+31100) of the old value 163460
[...]
10 stats differ between the current tree and HEAD
```

It's not _that_ significant tbh, but I wonder where to draw the line regarding optimisations vs code clarity.
