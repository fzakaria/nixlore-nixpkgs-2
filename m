From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error start nginx unit with use jemalloc memory allocator and glibc 2.34
Date: Sat, 04 Jun 2022 16:19:05 +0000
Message-ID: <167666.c1146643816@nixpkgs.nixlore.dev>
In-Reply-To: <167666@nixpkgs.nixlore.dev>
References: <167666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167666#issuecomment-1146643816
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using jemalloc globally (`environment.memoryAllocator.provider = "jemalloc";`) and noted some apps fail. Debugging them showed to be free-related.

To be more specific: Spotify and Discord crashed on start, Firefox when exiting, and TabNine would freeze. One can have the same "fun" with `LD_PRELOAD=/nix/store/${jemalloc}/lib/libjemalloc.so spotify`.

Looking positively, a lot of stuff seems to work...

PS: I did not have the guts to test https://github.com/NixOS/nixpkgs/pull/171859.
