From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trealla: 2.2.6 -> 2.8.4
Date: Sat, 04 Mar 2023 21:10:39 +0000
Message-ID: <215567.c1454879922@nixpkgs.nixlore.dev>
In-Reply-To: <215567@nixpkgs.nixlore.dev>
References: <215567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215567#issuecomment-1454879922
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks darwin because of the dependency on valgrind.

```
git bisect start
# status: waiting for both good and bad commits
# bad: [c161aeca1488f584226f160687c29932621418a5] Merge pull request #218971 from marsam/update-redis
git bisect bad c161aeca1488f584226f160687c29932621418a5
# status: waiting for good commit(s), bad commit known
# bad: [c161aeca1488f584226f160687c29932621418a5] Merge pull request #218971 from marsam/update-redis
git bisect bad c161aeca1488f584226f160687c29932621418a5
# status: waiting for good commit(s), bad commit known
# good: [77e7586bf6ce60a2609aec3301215df5b59bba49] Merge pull request #206443 from r-ryantm/auto-update/firefox-unwrapped
git bisect good 77e7586bf6ce60a2609aec3301215df5b59bba49
# good: [5c74f3f8e551b0ea8fcc71af812381f37e554498] Merge staging-next into staging
git bisect good 5c74f3f8e551b0ea8fcc71af812381f37e554498
# bad: [2cdcf96d630d2bb46f018a90ec567eb4a8e6e631] Merge pull request #216095 from r-ryantm/auto-update/fly
git bisect bad 2cdcf96d630d2bb46f018a90ec567eb4a8e6e631
# good: [7c0fd8318e029d45b7ef2d0602cced43864f7dc2] Merge pull request #214321 from NickCao/pony
git bisect good 7c0fd8318e029d45b7ef2d0602cced43864f7dc2
# good: [845cf07acc9610cadb7eeb787da88065a1efbec4] Merge pull request #215192 from mweinelt/wallabag-2.5.4
git bisect good 845cf07acc9610cadb7eeb787da88065a1efbec4
# bad: [7d37fa345e288dcde9d7e26c329645dd363524a2] Merge pull request #215175: gnomeExtensions: auto-update
git bisect bad 7d37fa345e288dcde9d7e26c329645dd363524a2
# good: [e3058e0e3ffea7982c4fcc9d168ed8ddf4a39581] Merge pull request #215427 from bbigras/anytype
git bisect good e3058e0e3ffea7982c4fcc9d168ed8ddf4a39581
# bad: [66a9e6c8b06fa1f3ebbd19b0c3356626a0d0c814] Merge pull request #215527 from SubhrajyotiSen/update-maestro
git bisect bad 66a9e6c8b06fa1f3ebbd19b0c3356626a0d0c814
# good: [7b2a482ea0240ef989001c6a6c28b47db7790483] Merge pull request #208795 from wucke13/dev/wucke13/fix-sssd
git bisect good 7b2a482ea0240ef989001c6a6c28b47db7790483
# bad: [53bf06bddb9c9ac741eb7678df14ecb9ecae8286] Merge pull request #215512 from kouyk/update/tailscale
git bisect bad 53bf06bddb9c9ac741eb7678df14ecb9ecae8286
# good: [844a738b1f91ee21bc4e7df3710c1ba9235d3041] Merge pull request #215455 from domenkozar/module-errors
git bisect good 844a738b1f91ee21bc4e7df3710c1ba9235d3041
# good: [03b08dca798e2ffcbba4cc00d6a5b94f6a775ffa] Merge pull request #206026 from tehmatt/tehmatt-flac2all
git bisect good 03b08dca798e2ffcbba4cc00d6a5b94f6a775ffa
# good: [3c6e6c6433e45390c8e84402de6e7debf3f21c5a] Merge pull request #214337 from hauleth/ft/update-netdata-go.d.plugin-to-0.50.0
git bisect good 3c6e6c6433e45390c8e84402de6e7debf3f21c5a
# bad: [d53177da93afb7492b8681b6933a2dd5d547d7ad] trealla: 2.2.6 -> 2.8.4
git bisect bad d53177da93afb7492b8681b6933a2dd5d547d7ad
# good: [79f3b75f3c542a0b2c79f0ebd3e1a046f0af546a] picat: 3.0p4 -> 3.3p3
git bisect good 79f3b75f3c542a0b2c79f0ebd3e1a046f0af546a
# first bad commit: [d53177da93afb7492b8681b6933a2dd5d547d7ad] trealla: 2.2.6 -> 2.8.4
```
