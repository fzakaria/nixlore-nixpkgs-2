From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: build with cmake, fixes cross compilation
Date: Sun, 02 Oct 2022 19:05:17 +0000
Message-ID: <193886.r1127681778@nixpkgs.nixlore.dev>
In-Reply-To: <193886@nixpkgs.nixlore.dev>
References: <193886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193886#pullrequestreview-1127681778
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The new binary performs noticeably worse. I suspect it ends up passing different optimization flags to the compiler in the end? Could you look into this?

```
Benchmark 1: result-bin-before/bin/flac -t album/*.flac
  Time (mean ± σ):      5.037 s ±  0.113 s    [User: 4.834 s, System: 0.120 s]
  Range (min … max):    4.955 s …  5.282 s    10 runs
 
Benchmark 2: result-bin-cmake/bin/flac -t album/*.flac
  Time (mean ± σ):      5.307 s ±  0.040 s    [User: 5.072 s, System: 0.136 s]
  Range (min … max):    5.257 s …  5.381 s    10 runs
 
Summary
  'result-bin-before/bin/flac -t album/*.flac' ran
    1.05 ± 0.03 times faster than 'result-bin-cmake/bin/flac -t album/*.flac'
```
