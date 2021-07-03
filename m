From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing any gcc version also installs version 10 and defaults to the latter
Date: Sat, 03 Jul 2021 02:08:58 +0000
Message-ID: <127249.c873328314@nixpkgs.nixlore.dev>
In-Reply-To: <127249@nixpkgs.nixlore.dev>
References: <127249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127249#issuecomment-873328314
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git bisect came back with af802654b91e150fdaa8e32c29a0eefbdf953597 as the bad commit:
```
git bisect log
git bisect start
# good: [0b8312660aaa34cc87bdf5e3776bcaf4c5ba3c59] gcc10: fix building darwin->linux cross compiler
git bisect good 0b8312660aaa34cc87bdf5e3776bcaf4c5ba3c59
# bad: [c40d0126f85b4b38bbcee0812366de9e0948c4ec] Merge pull request #129022 from Mic92/flask-compress
git bisect bad c40d0126f85b4b38bbcee0812366de9e0948c4ec
# bad: [0667f269fc138184d930d606b2a1dc4e9e6187f7] Merge staging-next into staging
git bisect bad 0667f269fc138184d930d606b2a1dc4e9e6187f7
# good: [9e062723b2d60d2be85268fb7eebb28abce0b5af] Merge master into staging-next
git bisect good 9e062723b2d60d2be85268fb7eebb28abce0b5af
# bad: [add2d890824281417852b38cf2804fc01b3bd81e] Merge master into staging-next
git bisect bad add2d890824281417852b38cf2804fc01b3bd81e
# good: [afead527c444e9459fc0a32c9b9992862ef9e77e] Merge pull request #105615 from collares/sage-update
git bisect good afead527c444e9459fc0a32c9b9992862ef9e77e
# good: [507f0fc185b1ff414d16e8e0267a0cc430dfca83] Merge pull request #107350 from fabaff/msgpack
git bisect good 507f0fc185b1ff414d16e8e0267a0cc430dfca83
# bad: [bde5fee350d6fa83c550cd5a8df03b6fd3e44a93] Merge pull request #108463 from 1000101/pgmodeler
git bisect bad bde5fee350d6fa83c550cd5a8df03b6fd3e44a93
# bad: [a6e50716bd5db56903b2b1044be308e12d466e53] Merge pull request #107890 from cpcloud/prom-more-relabel-actions
git bisect bad a6e50716bd5db56903b2b1044be308e12d466e53
# bad: [f19b7b03a03b7f1d5beb44471eb9298de4b9e186] Merge branch 'master' into staging-next
git bisect bad f19b7b03a03b7f1d5beb44471eb9298de4b9e186
# good: [e8a8d380ec4fd84eb60a615ea11b4c88eb98fbb8] Merge pull request #107490 from gebner/gstreamer-wrapper
git bisect good e8a8d380ec4fd84eb60a615ea11b4c88eb98fbb8
# bad: [760bb86156afaba267759483f407e1064dea950b] perlPackages.ExtUtilsPkgConfig: disable checks
git bisect bad 760bb86156afaba267759483f407e1064dea950b
# good: [8cedad3fe60cc1350ffd639a283a480a8563757e] gtk-doc: 1.33.0 -> 1.33.1
git bisect good 8cedad3fe60cc1350ffd639a283a480a8563757e
# good: [9ddbef87ecb9be3c6ad49cabf727cf8b3c10693b] Merge staging-next into staging
git bisect good 9ddbef87ecb9be3c6ad49cabf727cf8b3c10693b
# bad: [b1b3ca79073ba82b551906fd11cc0ca086f81894] gcc: make -fcommon default on gcc10
git bisect bad b1b3ca79073ba82b551906fd11cc0ca086f81894
# good: [3a3b682793042046233421a60deb71e4d0750bb6] Merge pull request #103674 from chkno/lcms-src-fix
git bisect good 3a3b682793042046233421a60deb71e4d0750bb6
# good: [2d9193f9f032c52594d90eb64b8c4ffa8c615354] Merge staging-next into staging
git bisect good 2d9193f9f032c52594d90eb64b8c4ffa8c615354
# bad: [af802654b91e150fdaa8e32c29a0eefbdf953597] use gcc10 instead of gcc9
git bisect bad af802654b91e150fdaa8e32c29a0eefbdf953597
# first bad commit: [af802654b91e150fdaa8e32c29a0eefbdf953597] use gcc10 instead of gcc9
```
