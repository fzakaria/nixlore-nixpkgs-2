From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stockfish with extra cpu features
Date: Sun, 22 Aug 2021 07:44:17 +0000
Message-ID: <135222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135222
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
The official Stockfish downloads page has five downloads for Linux, each compiled with a custom `ARCH` string:
- BMI2, built with `ARCH=x86-64-bmi2`
- AVX2, built with `ARCH=x86-64-avx2`
- POPCNT, built with (unknown, possibly `ARCH=x86-64-sse3-popcnt`)
- SSSE3, built with `ARCH=x86-64-ssse3`
- 64-bit, built with (unknown)

The downloads page states: "The binaries at the top of the table are fastest, but may not support all CPUs. If you don't know which CPU you have, you can go down the list and pick the first binary that does not crash.".

Having a separate Nixpkgs attr for each build shouldn't be a problem as building stockfish takes less than ten seconds (on my system).

Alternatively we could maybe use `hostPlatform.avx2Support`, etc (although note there's no `hostPlatform.bmi2Support`.

**Metadata**

* attr: `pkgs.stockfish`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135222
