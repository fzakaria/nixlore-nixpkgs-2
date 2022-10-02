From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable checkMeta by default again
Date: Sun, 02 Oct 2022 13:49:16 +0000
Message-ID: <194058.c1264648713@nixpkgs.nixlore.dev>
In-Reply-To: <194058@nixpkgs.nixlore.dev>
References: <194058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194058#issuecomment-1264648713
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it was brought up in the original PR a couple of times, and it was very easy to do, I ran a benchmark eval of `nixosTests.simple` (since evaluating a NixOS system felt like a good realistic test) on 198b38f54d38f3a6031ea9932f133ee06ab19203 (master from a few hours ago) with and without `checkMeta` enabled.

Benchmark results
```
% hyperfine -w 1 -m 10 'nix-instantiate -E "with import ./. { config.checkMeta = true; }; nixosTests.simple"' 'nix-instantiate -E "with import ./. { config.checkMeta = false; }; nixosTests.simple"'
Benchmark 1: nix-instantiate -E "with import ./. { config.checkMeta = true; }; nixosTests.simple"
  Time (mean ± σ):      5.367 s ±  0.255 s    [User: 3.855 s, System: 0.776 s]
  Range (min … max):    4.872 s …  5.703 s    10 runs

Benchmark 2: nix-instantiate -E "with import ./. { config.checkMeta = false; }; nixosTests.simple"
  Time (mean ± σ):      5.396 s ±  0.381 s    [User: 3.900 s, System: 0.767 s]
  Range (min … max):    4.875 s …  6.084 s    10 runs

Summary
  'nix-instantiate -E "with import ./. { config.checkMeta = true; }; nixosTests.simple"' ran
    1.01 ± 0.09 times faster than 'nix-instantiate -E "with import ./. { config.checkMeta = false; }; nixosTests.simple"'
hyperfine -w 1 -m 10    85,95s user 17,11s system 86% cpu 1:59,02 total
```
It was slightly _faster_ with meta checks enabled, but that effect was dwarfed by uncertainty.  Anyway, this suggests eval time is not meaningfully affected by this change.
