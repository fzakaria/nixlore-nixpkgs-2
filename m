From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Thu, 01 Dec 2022 14:33:52 +0000
Message-ID: <202526.r1195063952@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#pullrequestreview-1195063952
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I still see two problems:
1) aes is not present in **any** Microarchitecture level, but here it is included in 3 of them, it should be removed. Not even building with -march=nehalem enables aes:
```
gcc -march=nehalem -mtune=generic -Q --help=target

-maes                       		[disabled]
```
2) LAHF-SAHF, CMPXCHG16B.. etc should be enabled too. In fact: 
gcc -msse3 -mssse3 -msse4.2 -msse4.1 -Q --help=target
```
  -msahf                      		[disabled]
  -mcx16                      		[disabled]
...
```
Also, isn't there a way to avoid redefining every single architecture and use compiler flags directly?
