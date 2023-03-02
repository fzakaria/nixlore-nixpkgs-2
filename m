From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-gui: 0.18.1.2 -> 0.18.2.0
Date: Thu, 02 Mar 2023 17:03:24 +0000
Message-ID: <219122.c1452212190@nixpkgs.nixlore.dev>
In-Reply-To: <219122@nixpkgs.nixlore.dev>
References: <219122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219122#issuecomment-1452212190
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried updating it, however there are a lot of problems I ran into. Please keep in mind that I never coded in C++, neither I am expert at compilation or/and nix ecosystem.

One of the main problems is the amount of resources needed for compilation. I have 16 cores, 16gb of ram and 8gb of swap. In monero repository, they recommend using 2gb per thread. During compilation it just fill up all available memory, crashing half of the OS. And `NIX_BUILD_CORES` doesn't seem to affect the amount of threads during compilation (`gcc` specifically). 

Also, it's hard to test `monero-cli` binaries, since there are a lot of them. There are tests in monero repo that could possibly be wrapped into package tests. But apparently they take hours to run.

Another thing, that both monero and monero-gui repos use git submodules extensively for dependencies. So there are a few patches used to use libraries from nixpkgs, which I think might also need updating.

All those problems are solvable, but since I don't have much experience in the specifics, it might take me some time to solve them. So not sure what the best way here, I guess I will close this PR, and make it into an issue. And then if solve all of that, and this package is still not updated, I will reopen PR.
