From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rr fails to build in unstable
Date: Mon, 25 Jan 2021 14:06:40 +0000
Message-ID: <110756.c766839801@nixpkgs.nixlore.dev>
In-Reply-To: <110756@nixpkgs.nixlore.dev>
References: <110756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110756#issuecomment-766839801
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @FRidh since I suspect this is gcc10 related. Build worked right before af802654b91e150fdaa8e32c29a0eefbdf953597 though dependencies failed to build at that sha so I'm not sure when the current failure started.

Here's my bisect log:

```
ivan@tobati:~/nixops/aij/unstable$ git bisect log
# bad: [187af93c1972b7c1930bc48a91c42a22ecba86ec] Merge pull request #78430 from puckipedia/fix-initrd-silent
# good: [ed4d6a8eff74b3b6e372778b64d9a90e6c8c93aa] linux-hardened: Switch to 5.10
# good: [2d9193f9f032c52594d90eb64b8c4ffa8c615354] Merge staging-next into staging
git bisect start '187af93c1972b7c1930bc48a91c42a22ecba86ec' 'ed4d6a8eff74b3b6e372778b64d9a90e6c8c93aa' 'gcc10^'
# bad: [c92a996c8f82467bcdd8566981d0c71b42c74833] Merge pull request #108602 from mweinelt/home-assistant
git bisect bad c92a996c8f82467bcdd8566981d0c71b42c74833
# bad: [d9dba88d08a9cdf483c3d45f0d7220cf97a4ce64] Merge pull request #106742 from freezeboy/migrate-qt515
git bisect bad d9dba88d08a9cdf483c3d45f0d7220cf97a4ce64
# bad: [a7ac72d80d6735d0203fb57b6708b09052b72de7] Merge pull request #108326 from thiagokokada/bump-denonavr
git bisect bad a7ac72d80d6735d0203fb57b6708b09052b72de7
# bad: [279110cd86e9c969f8f2942675f7c73cfe4059d3] Merge master into staging-next
git bisect bad 279110cd86e9c969f8f2942675f7c73cfe4059d3
# bad: [f19b7b03a03b7f1d5beb44471eb9298de4b9e186] Merge branch 'master' into staging-next
git bisect bad f19b7b03a03b7f1d5beb44471eb9298de4b9e186
# bad: [ff873c7c213c0ab112a60b151a12261bbb40a585] Merge master into staging-next
git bisect bad ff873c7c213c0ab112a60b151a12261bbb40a585
# bad: [1c89832fd5cb1c3be4a5bb9b483e219b06db0f25] refind: fix build on gcc10
git bisect bad 1c89832fd5cb1c3be4a5bb9b483e219b06db0f25
# bad: [968805c37b83dee736b868ee84d0b7451714115f] Revert "Revert "Revert "Revert "libbfd: fix build""""
git bisect bad 968805c37b83dee736b868ee84d0b7451714115f
# skip: [2fba99c47cfbf57b2ca1faeea7e57d4bac223194] game-music-emu: 0.6.1 -> 0.6.3
git bisect skip 2fba99c47cfbf57b2ca1faeea7e57d4bac223194
# skip: [b1b3ca79073ba82b551906fd11cc0ca086f81894] gcc: make -fcommon default on gcc10
git bisect skip b1b3ca79073ba82b551906fd11cc0ca086f81894
# skip: [5a25e3e7e9a27e7195289d954c24b42640bc9567] dhcp: fix build with gcc10
git bisect skip 5a25e3e7e9a27e7195289d954c24b42640bc9567
# skip: [3205b32bf6967f224f6dd55d1c98fdbe7fdde3df] Revert commits on binutils for OpenRISC 1000
git bisect skip 3205b32bf6967f224f6dd55d1c98fdbe7fdde3df
# skip: [9544382a41cee3a032cc8a7c21163a8399520197] libomxil-bellagio: fix build with gcc10
git bisect skip 9544382a41cee3a032cc8a7c21163a8399520197
# skip: [af802654b91e150fdaa8e32c29a0eefbdf953597] use gcc10 instead of gcc9
git bisect skip af802654b91e150fdaa8e32c29a0eefbdf953597
# bad: [dde943e5356b3c26cad31bfe5379e880007643e4] Revert "Revert "Merge pull request #86954 from lovesegfault/binutils-2.34""
git bisect bad dde943e5356b3c26cad31bfe5379e880007643e4
# only skipped commits left to test
# possible first bad commit: [dde943e5356b3c26cad31bfe5379e880007643e4] Revert "Revert "Merge pull request #86954 from lovesegfault/binutils-2.34""
# possible first bad commit: [3205b32bf6967f224f6dd55d1c98fdbe7fdde3df] Revert commits on binutils for OpenRISC 1000
# possible first bad commit: [5a25e3e7e9a27e7195289d954c24b42640bc9567] dhcp: fix build with gcc10
# possible first bad commit: [2fba99c47cfbf57b2ca1faeea7e57d4bac223194] game-music-emu: 0.6.1 -> 0.6.3
# possible first bad commit: [9544382a41cee3a032cc8a7c21163a8399520197] libomxil-bellagio: fix build with gcc10
# possible first bad commit: [b1b3ca79073ba82b551906fd11cc0ca086f81894] gcc: make -fcommon default on gcc10
# possible first bad commit: [af802654b91e150fdaa8e32c29a0eefbdf953597] use gcc10 instead of gcc9

```
