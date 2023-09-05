From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: remove assumption of exactly two cross stages
Date: Tue, 05 Sep 2023 20:37:18 +0000
Message-ID: <251299.c1707277072@nixpkgs.nixlore.dev>
In-Reply-To: <251299@nixpkgs.nixlore.dev>
References: <251299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299#issuecomment-1707277072
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was the extra stages
![image](https://github.com/NixOS/nixpkgs/assets/56650223/db553121-4f43-4bab-9c50-a6bbc86d9f3b)

`NIX_SHOW_STATS=1 nix-instantiate -A pkgsCross.aarch64-multiplatform.bash`
```diff
3c3
<   "cpuTime": 0.19761300086975098,
---
>   "cpuTime": 0.19300399720668793,
5,7c5,7
<     "bytes": 7536160,
<     "elements": 374460,
<     "number": 283780
---
>     "bytes": 8005344,
>     "elements": 394312,
>     "number": 303178
11c11
<     "totalBytes": 104882656
---
>     "totalBytes": 116688640
14,24c14,24
<     "bytes": 1682440,
<     "concats": 7054,
<     "elements": 210305
<   },
<   "nrAvoided": 393536,
<   "nrFunctionCalls": 255442,
<   "nrLookups": 113863,
<   "nrOpUpdateValuesCopied": 3048123,
<   "nrOpUpdates": 17927,
<   "nrPrimOpCalls": 175909,
<   "nrThunks": 681368,
---
>     "bytes": 1986528,
>     "concats": 7060,
>     "elements": 248316
>   },
>   "nrAvoided": 412934,
>   "nrFunctionCalls": 274757,
>   "nrLookups": 114224,
>   "nrOpUpdateValuesCopied": 3363935,
>   "nrOpUpdates": 18007,
>   "nrPrimOpCalls": 176018,
>   "nrThunks": 719493,
26,28c26,28
<     "bytes": 63105280,
<     "elements": 3841922,
<     "number": 102158
---
>     "bytes": 71197280,
>     "elements": 4328578,
>     "number": 121252
38c38
<     "number": 22681
---
>     "number": 22683
41,42c41,42
<     "bytes": 19680096,
<     "number": 820004
---
>     "bytes": 21508920,
>     "number": 896205
```
