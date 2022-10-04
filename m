From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: build with cmake, fixes cross compilation
Date: Tue, 04 Oct 2022 18:08:09 +0000
Message-ID: <193886.c1267369915@nixpkgs.nixlore.dev>
In-Reply-To: <193886@nixpkgs.nixlore.dev>
References: <193886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193886#issuecomment-1267369915
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a fool, I was comparing the current PR to master, which still has flac 1.3.4..., the regression is an upstream one, unrelated to this PR. I now no longer find a difference between the two:

```
Benchmark 1: result-bin-cmake/bin/flac -t album/*.flac
  Time (mean ± σ):      4.854 s ±  0.140 s    [User: 4.753 s, System: 0.096 s]
  Range (min … max):    4.702 s …  5.111 s    10 runs
 
Benchmark 2: result-bin-before/bin/flac -t album/*.flac
  Time (mean ± σ):      4.912 s ±  0.078 s    [User: 4.815 s, System: 0.091 s]
  Range (min … max):    4.783 s …  4.991 s    10 runs
 
Summary
  'result-bin-cmake/bin/flac -t album/*.flac' ran
    1.01 ± 0.03 times faster than 'result-bin-before/bin/flac -t album/*.flac'
```
