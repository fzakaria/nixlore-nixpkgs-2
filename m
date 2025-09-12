From: "codyhahn" <codyhahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stockfish with extra cpu features
Date: Fri, 12 Sep 2025 23:46:02 +0000
Message-ID: <135222.c3287151338@nixpkgs.nixlore.dev>
In-Reply-To: <135222@nixpkgs.nixlore.dev>
References: <135222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135222#issuecomment-3287151338
X-GitHub-Login: codyhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is years later, and the situation may be slightly different, but I highly support this idea. With Stockfish 17.1, there are now 7 different x86-64 versions available on both the [download page](https://stockfishchess.org/download/) as well as the [Github releases](https://github.com/official-stockfish/Stockfish/releases/tag/sf_17.1):
- AVX2
- POPCNT
- VNNI-512
- VNNI-256
- AVX-512
- BMI2
- 64-bit

Many people adding the package to their config will not be aware of the different versions, and the default/only option from nixpkgs (without an override) is 64-bit, which is the slowest of them all (but works on all x86-64 systems). The vast majority of people will have a system capable of running a faster version. 64-bit isn't even the default on Stockfish's download page - AVX2 is. (I do think it's fine to have the guaranteed one as the default, though, given Nix's goal of being consistent across systems.)

I did some quick testing on my own system, and by overriding the package to use VNNI-512, the engine ran about 2.5x faster (from ~8,000 nodes/s to ~20,000 nodes/s); so I think giving people a more clear option could help save a good amount of time.

If the maintainers are in agreement, I would be more than happy to work on making a pull request after we discuss the particulars.
