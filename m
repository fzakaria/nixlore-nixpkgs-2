From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra failure] attribute 'elkPackages' missing, at /build/source/pkgs/tools/misc/logstash/6.x.nix:58:30
Date: Fri, 18 Jun 2021 08:28:31 +0000
Message-ID: <127274.c863860421@nixpkgs.nixlore.dev>
In-Reply-To: <127274@nixpkgs.nixlore.dev>
References: <127274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127274#issuecomment-863860421
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem! My bisect completed just now and returned d1d37feb6d21180b7f7b47cf681613a09228da0a, which is a master->staging-next merge.

bisect log
I still consider myself somewhat of a novice when it comes to bisecting, so I might have made a mistake.

bisect run command
```
git bisect run nix-build pkgs/top-level/release.nix -A tarball
```
log
```
git bisect start
# bad: [c06cb69ca0dc02b37e27104ac8415c3cab173328] networkmanager: fix updateScript
git bisect bad c06cb69ca0dc02b37e27104ac8415c3cab173328
# good: [0747387223edf1aa5beaedf48983471315d95e16] Merge pull request #126998 from Artturin/update-discord
git bisect good 0747387223edf1aa5beaedf48983471315d95e16
# bad: [2d104c99a7d99ead0a9eeb74f1f523aa77aae743] Merge master into staging-next
git bisect bad 2d104c99a7d99ead0a9eeb74f1f523aa77aae743
# good: [39f8014bf704011154a2b5858f50ca5d42788f9b] Merge master into staging-next
git bisect good 39f8014bf704011154a2b5858f50ca5d42788f9b
# good: [f36f78c8034efd05eb5f47bdd51ed1375faf70fb] Merge master into staging-next
git bisect good f36f78c8034efd05eb5f47bdd51ed1375faf70fb
# good: [212846c302a1e805d325b256111e6833f2ae30ba] Merge master into staging-next
git bisect good 212846c302a1e805d325b256111e6833f2ae30ba
# bad: [d1d37feb6d21180b7f7b47cf681613a09228da0a] Merge branch 'master' into staging-next
git bisect bad d1d37feb6d21180b7f7b47cf681613a09228da0a
# good: [ec4b7ebf8686e1162e2e7406996a2650a34870d4] Merge master into staging-next
git bisect good ec4b7ebf8686e1162e2e7406996a2650a34870d4
# good: [13f31f60bf933de43c4b4f5c6601a7a2376cd334] Merge master into staging-next
git bisect good 13f31f60bf933de43c4b4f5c6601a7a2376cd334
# good: [f2ba460019c8ceb7af3967520f98a6836e759217] Merge master into staging-next
git bisect good f2ba460019c8ceb7af3967520f98a6836e759217
# good: [91171e295574bd7721cafeaf4200c807952275a7] Merge branch 'master' into staging-next
git bisect good 91171e295574bd7721cafeaf4200c807952275a7
# first bad commit: [d1d37feb6d21180b7f7b47cf681613a09228da0a] Merge branch 'master' into staging-next
```
Note the the tarball function removes `meta` and `passthru`. Perhaps an easy solution is to remove `tests` as well. I don't suppose we have many tarballs that are only ever referenced through `passthru.tests`?
