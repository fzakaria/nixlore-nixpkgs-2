From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 300x regression in binutils `strip` performance
Date: Tue, 06 Jul 2021 17:55:33 +0000
Message-ID: <129467.c874965656@nixpkgs.nixlore.dev>
In-Reply-To: <129467@nixpkgs.nixlore.dev>
References: <129467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129467#issuecomment-874965656
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick automatic bisection:
```sh
git bisect bad $(git merge-base origin/master origin/nixos-21.05)
git bisect good $(git merge-base origin/master origin/nixos-20.09)
git bisect run sh -c "NIX_PATH=nixpkgs=. nix-shell -p binutils --run 'cp test.a.orig test.a && timeout 2 strip test.a'"
```
After 1 minute, we got the answer:
```
306aefd9fc015c32dfcfcffcc301f362fb996201 is the first bad commit
commit 306aefd9fc015c32dfcfcffcc301f362fb996201
Author: Bernardo Meurer <bernardo@meurer.org>
Date:   Mon Jan 4 19:52:46 2021 -0800

    binutils: 2.34 -> 2.35.1
```
Log:
```
# git bisect log                                                                                                         
git bisect start
# bad: [d9de79194aaa0077fe19e8296711c22dfe238e96] Merge pull request #123279 from NixOS/staging-next
git bisect bad d9de79194aaa0077fe19e8296711c22dfe238e96
# good: [9f05c50be198a396eb6c555fc239a2e0da42c9a5] libarchive: Fix Windows build
git bisect good 9f05c50be198a396eb6c555fc239a2e0da42c9a5
# bad: [094c85ece5c68085958fc3338bf24a2b32f131aa] Merge pull request #111449 from helsinki-systems/xserver
git bisect bad 094c85ece5c68085958fc3338bf24a2b32f131aa
# good: [4c123fce1d50e296a0cc85a678a1d898e08f81a0] Merge pull request #99195 from berbiche/fix-fractal
git bisect good 4c123fce1d50e296a0cc85a678a1d898e08f81a0
# good: [bc30d1eb34b516e94acbc9cf08e39adab5d2950f] Merge master into staging-next
git bisect good bc30d1eb34b516e94acbc9cf08e39adab5d2950f
# bad: [b7f20dcd026426f900d81b76391d402049b96ca8] Merge master into staging-next
git bisect bad b7f20dcd026426f900d81b76391d402049b96ca8
# good: [add2d890824281417852b38cf2804fc01b3bd81e] Merge master into staging-next
git bisect good add2d890824281417852b38cf2804fc01b3bd81e
# good: [195c3acf8f846b9b28f75690062d7a284e754bd4] Merge pull request #86912 from iblech/patch-15
git bisect good 195c3acf8f846b9b28f75690062d7a284e754bd4
# good: [d8d06d1cec862335f303d823dea6753488b8c944] Merge pull request #109455 from siraben/remove-stdenv-lib
git bisect good d8d06d1cec862335f303d823dea6753488b8c944
# good: [d4682547f8e18c21ced294bfb09635ebe92e0164] Merge pull request #109587 from LeSuisse/djvu2pdf-fix-broken-homepage-url
git bisect good d4682547f8e18c21ced294bfb09635ebe92e0164
# good: [0b6f223eec798ab5ce70fa210b921e7cb20c1492] Merge pull request #104756 from Mazurel/qucs-s
git bisect good 0b6f223eec798ab5ce70fa210b921e7cb20c1492
# bad: [bd9e17e21fe6e4cdb42c93dd6a35b51b039a5e99] Merge staging-next into staging
git bisect bad bd9e17e21fe6e4cdb42c93dd6a35b51b039a5e99
# good: [379ca4ddcffbd749b705c1bd6798abb6dfefde25] Merge staging-next into staging
git bisect good 379ca4ddcffbd749b705c1bd6798abb6dfefde25
# good: [0cba5d222683f8b51f3ec023f378349376a9eff4] Merge staging-next into staging
git bisect good 0cba5d222683f8b51f3ec023f378349376a9eff4
# good: [8646eeebf5af125cf29c7289235da70a31a83603] breeze-icons: take from plasma5Packages
git bisect good 8646eeebf5af125cf29c7289235da70a31a83603
# good: [0934b7077c651bffd9c6c72cc4cc9a13efa25846] qt5-packages.nix: fix title
git bisect good 0934b7077c651bffd9c6c72cc4cc9a13efa25846
# bad: [bfb627d78f25de2ccf9e2af46e500d0030d3abe7] gpgme: 1.15.0 -> 1.15.1
git bisect bad bfb627d78f25de2ccf9e2af46e500d0030d3abe7
# bad: [306aefd9fc015c32dfcfcffcc301f362fb996201] binutils: 2.34 -> 2.35.1
git bisect bad 306aefd9fc015c32dfcfcffcc301f362fb996201
# first bad commit: [306aefd9fc015c32dfcfcffcc301f362fb996201] binutils: 2.34 -> 2.35.1
```
