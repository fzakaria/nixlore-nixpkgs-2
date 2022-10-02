From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable checkMeta by default again
Date: Sun, 02 Oct 2022 14:12:41 +0000
Message-ID: <194058.c1264653603@nixpkgs.nixlore.dev>
In-Reply-To: <194058@nixpkgs.nixlore.dev>
References: <194058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194058#issuecomment-1264653603
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it's also slightly faster with `checkMeta` enabled. About 0.02s rounded up. Same method used as @Profpatsch.

output
<pre>
❯ bench --output bench.html 'nix-instantiate -E "with import ./. { config.checkMeta = false; }; nixosTests.simple"' 'nix-instantiate -E "with import ./. { config.checkMeta = true; }; nixosTests.simple"'
benchmarking bench/nix-instantiate -E "with import ./. { config.checkMeta = false; }; nixosTests.simple"
time                 2.274 s    (2.231 s .. 2.340 s)
                     1.000 R²   (1.000 R² .. 1.000 R²)
mean                 2.316 s    (2.295 s .. 2.327 s)
std dev              22.30 ms   (17.96 ms .. 25.46 ms)
variance introduced by outliers: 19% (moderately inflated)

benchmarking bench/nix-instantiate -E "with import ./. { config.checkMeta = true; }; nixosTests.simple"
time                 2.283 s    (2.267 s .. 2.314 s)
                     1.000 R²   (1.000 R² .. 1.000 R²)
mean                 2.297 s    (2.289 s .. 2.312 s)
std dev              14.35 ms   (113.2 μs .. 18.86 ms)
variance introduced by outliers: 19% (moderately inflated)
</pre>
