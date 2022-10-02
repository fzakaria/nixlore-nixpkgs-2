From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable checkMeta by default again
Date: Sun, 02 Oct 2022 14:04:43 +0000
Message-ID: <194058.c1264651795@nixpkgs.nixlore.dev>
In-Reply-To: <194058@nixpkgs.nixlore.dev>
References: <194058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194058#issuecomment-1264651795
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw:

```
> bench --output bench.html 'nix-instantiate -E "with import ./. { config.checkMeta = false; }; nixosTests.simple"' 'nix-instantiate -E "with im
port ./. { config.checkMeta = true; }; nixosTests.simple"'
benchmarking bench/nix-instantiate -E "with import ./. { config.checkMeta = false; }; nixosTests.simple"
time                 3.814 s    (3.763 s .. 3.868 s)
                     1.000 R²   (1.000 R² .. 1.000 R²)
mean                 3.693 s    (3.617 s .. 3.733 s)
std dev              72.52 ms   (31.42 ms .. 91.44 ms)
variance introduced by outliers: 19% (moderately inflated)

benchmarking bench/nix-instantiate -E "with import ./. { config.checkMeta = true; }; nixosTests.simple"
time                 3.562 s    (3.377 s .. 3.946 s)
                     0.999 R²   (0.997 R² .. 1.000 R²)
mean                 3.742 s    (3.666 s .. 3.821 s)
std dev              99.40 ms   (42.03 ms .. 133.2 ms)
variance introduced by outliers: 19% (moderately inflated)
```

I get a small median increase by `0.05s` per evaluation.
