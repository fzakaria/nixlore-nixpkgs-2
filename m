From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python: interpreter package not reproducible
Date: Tue, 30 Aug 2022 14:53:10 +0000
Message-ID: <188978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188978
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the python interpreter twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches.

For more background on the cause(s) of this problem, see #120858 and further resources linked there.

Notably, the remaining known upstream issue (https://github.com/python/cpython/issues/81777) has been fixed in Python 3.11, so we should verify the problem remains after bumping the default python version to 3.11.

Anecdotally, on nixpkgs 6512b21eabb4d52e87ea2edcf31a288e67b2e4f8 `nix-build --check '<nixpkgs>' -A python311` indeed succeeded for me, which is promising.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188978
