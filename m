From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jemalloc: 5.2.1 -> 5.3.0
Date: Sat, 07 May 2022 10:27:55 +0000
Message-ID: <171859.c1120183009@nixpkgs.nixlore.dev>
In-Reply-To: <171859@nixpkgs.nixlore.dev>
References: <171859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171859#issuecomment-1120183009
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested `firefox-wayland`, `nixosTests.firefox` and `nixosTests.firefox-esr` on x86_64-linux.

I think x86_64-darwin fails here:

```
include/jemalloc/internal/rtree.h:118:3: error: constant expression evaluates to -12 which cannot be narrowed to type 'unsigned int' [-Wc++11-narrowing]
        {RTREE_NSB, RTREE_NHIB + RTREE_NSB}
         ^~~~~~~~~
```
