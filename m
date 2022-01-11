From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.34.2 -> 0.34.3
Date: Tue, 11 Jan 2022 01:30:32 +0000
Message-ID: <154309.c1009519007@nixpkgs.nixlore.dev>
In-Reply-To: <154309@nixpkgs.nixlore.dev>
References: <154309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154309#issuecomment-1009519007
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully bisected this, the notmuch tests started to fail with the gnupg upgrade:
```
flokli@ws:~/dev/nixos/nixpkgs|1ee8f771320 ⇒  git bisect log
git bisect start
# bad: [21dc827a948da8302b5b08cfdc81d58053a8e318] solana-testnet: init at 1.9.2 (#152055)
git bisect bad 21dc827a948da8302b5b08cfdc81d58053a8e318
# good: [971c10bb232cefba0840b65da3a61e61255ec8a9] Merge pull request #153466 from bryanasdev000/mdzk
git bisect good 971c10bb232cefba0840b65da3a61e61255ec8a9
# good: [91917122d3c8f22316c2f6128af1cc89988302c6] Merge pull request #126718 from roberth/testEqualDerivation
git bisect good 91917122d3c8f22316c2f6128af1cc89988302c6
# bad: [bfc5fca3426bafa452b466e4b09791563db91870] Merge master into staging-next
git bisect bad bfc5fca3426bafa452b466e4b09791563db91870
# good: [0f85f14d71103bf30c8f33f48261ced0af5e7bd9] python3Packages.s3fs: 2021.11.0 -> 2021.11.1
git bisect good 0f85f14d71103bf30c8f33f48261ced0af5e7bd9
# bad: [88d66d43080776f2cff363278d2d6b6f43ffa16e] Merge pull request #151672 from r-ryantm/auto-update/xwayland
git bisect bad 88d66d43080776f2cff363278d2d6b6f43ffa16e
# good: [3e2d1c1e6578add783f9f15921eadf8b35819246] Merge staging-next into staging
git bisect good 3e2d1c1e6578add783f9f15921eadf8b35819246
# bad: [e8d85c6c8c99cfa96770c143b548c8eb8e245022] kde-frameworks: 5.87 -> 5.89
git bisect bad e8d85c6c8c99cfa96770c143b548c8eb8e245022
# bad: [8d45187fd8b7eaa0e651dfd1ba9036e6e28634e6] Merge staging-next into staging
git bisect bad 8d45187fd8b7eaa0e651dfd1ba9036e6e28634e6
# bad: [7599020b2168d88475677f110d53a96895cb0557] Merge pull request #145434 from colemickens/gpg23
git bisect bad 7599020b2168d88475677f110d53a96895cb0557
# bad: [062de00b5a4d1444f98a3f8ea42b24304075a0d6] libcryptui: use 'gnupg' instead of versioned alias
git bisect bad 062de00b5a4d1444f98a3f8ea42b24304075a0d6
# bad: [55dc828ef658a66fc61128fe05fbdf209d526375] gnupg: fix eval by replaced alias 'libgpg-error'
git bisect bad 55dc828ef658a66fc61128fe05fbdf209d526375
# bad: [1ee8f771320b45651d21e4cdbf15141e1c143887] gnupg: 2.2.27 -> 2.3.3
git bisect bad 1ee8f771320b45651d21e4cdbf15141e1c143887
# first bad commit: [1ee8f771320b45651d21e4cdbf15141e1c143887] gnupg: 2.2.27 -> 2.3.3
```
```1ee8f771320b45651d21e4cdbf15141e1c143887 is the first bad commit
commit 1ee8f771320b45651d21e4cdbf15141e1c143887
Author: Cole Mickens <cole.mickens@gmail.com>
Date:   Wed Nov 10 12:47:21 2021 -0800

    gnupg: 2.2.27 -> 2.3.3

 pkgs/tools/security/gnupg/22.nix                   |  97 --------------------
 pkgs/tools/security/gnupg/23.nix                   | 101 +++++++++++++++++++++
 ...-of-previously-known-keys-even-without-UI.patch |  21 +++--
 .../security/gnupg/fix-libusb-include-path.patch   |   2 +-
 pkgs/top-level/all-packages.nix                    |   6 +-
 5 files changed, 116 insertions(+), 111 deletions(-)
 delete mode 100644 pkgs/tools/security/gnupg/22.nix
 create mode 100644 pkgs/tools/security/gnupg/23.nix
```
