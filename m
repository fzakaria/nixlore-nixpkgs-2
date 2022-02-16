From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl5.34.0-Net-SSLeay-1.88: perl is loading libcrypto in an unsafe way
Date: Wed, 16 Feb 2022 18:28:19 +0000
Message-ID: <160258.c1041990551@nixpkgs.nixlore.dev>
In-Reply-To: <160258@nixpkgs.nixlore.dev>
References: <160258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160258#issuecomment-1041990551
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this is breaking `gitFull` on `aarch64-darwin` and possibly a bunch more stuff too.

https://hydra.nixos.org/build/166485270 is a recent failing build, which points to this [scmdiff](https://hydra.nixos.org/api/scmdiff?rev1=2d666e4bf69a81a731f87a06aa54e3dd1dde217d&rev2=c6c7162876956ad42b07a47fd2dcd9328f338ca4&branch=&uri=https%3A%2F%2Fgithub.com%2Fnixos%2Fnixpkgs.git&type=git): 

This can be bisected with:

```
git bisect start 'c6c7162876956ad42b07a47fd2dcd9328f338ca4' '2d666e4bf69a81a731f87a06aa54e3dd1dde217d'
git bisect run nix build .#perl534Packages.NetSSLeay
# ...
git bisect log
# bad: [c6c7162876956ad42b07a47fd2dcd9328f338ca4] Merge remote-tracking branch 'origin/staging-next' into staging
# good: [2d666e4bf69a81a731f87a06aa54e3dd1dde217d] Merge master into staging-next
git bisect start 'c6c7162876956ad42b07a47fd2dcd9328f338ca4' '2d666e4bf69a81a731f87a06aa54e3dd1dde217d'
# bad: [e2293412d10bb090c93c5d692180f8862849f6d2] python3Packages.zipp: add pythonImportsCheck
git bisect bad e2293412d10bb090c93c5d692180f8862849f6d2
# bad: [b6b55c16bed61000a2529baa9de3669161461b99] python3Packages.lektor: 3.1.3 -> 3.3.1
git bisect bad b6b55c16bed61000a2529baa9de3669161461b99
# bad: [47a8b581f8dab19aa401f13badaebc8ff4e355c1] Merge pull request #155869 from r-ryantm/auto-update/rpcsvc-proto
git bisect bad 47a8b581f8dab19aa401f13badaebc8ff4e355c1
# bad: [ee7f178d3a459d72d744c4021100ef938cddcd96] Merge pull request #154979 from NickCao/gobject-introspection
git bisect bad ee7f178d3a459d72d744c4021100ef938cddcd96
# bad: [d6374a376b78fc0fecdcacb5ee8616981d503a0c] Merge pull request #154825 from risicle/ris-pillow-9.0.0
git bisect bad d6374a376b78fc0fecdcacb5ee8616981d503a0c
# bad: [81dd9e384a3f840b323b7e02c3d9f484e16bbf3f] python3Packages.ruamel-yaml-clib: 0.2.4 -> 0.2.6
git bisect bad 81dd9e384a3f840b323b7e02c3d9f484e16bbf3f
# bad: [7f94de344927a3f180a3311052e2de1b868d8713] Merge pull request #154765 from marsam/update-protobuf
git bisect bad 7f94de344927a3f180a3311052e2de1b868d8713
# bad: [9e394f8fb1ac96f948686f40fc222510d1a90a8c] protobuf3_18: 3.18.1 -> 3.18.2
git bisect bad 9e394f8fb1ac96f948686f40fc222510d1a90a8c
# bad: [f18712645601593b532996592debbcb6e18bff15] protobuf3_16: 3.16.0 -> 3.16.1
git bisect bad f18712645601593b532996592debbcb6e18bff15
# bad: [b7722510c4ed29060fc301757ea9decbdab2db64] Merge staging-next into staging
git bisect bad b7722510c4ed29060fc301757ea9decbdab2db64
# first bad commit: [b7722510c4ed29060fc301757ea9decbdab2db64] Merge staging-next into staging
```

Unfortunately though, b7722510c4ed29060fc301757ea9decbdab2db64 includes ~800 changes so this does not yet fully resolve the problem.

(One *possible* clue that I am currently exploring is that there is an openssl update in here from 1.1.1l -> 1.1.1m, https://github.com/NixOS/nixpkgs/commit/29f216c48a011569dd5282b8df1776ca86238ceb, https://github.com/NixOS/nixpkgs/pull/150733, though I don't know for sure that this is the problematic change.)

Other thoughts on how to debug this one?

Other notes: I haven't yet found definitive documentation about the unusual "Abort trap: 6" line this build is failing with; however, some searching did turn up https://stackoverflow.com/questions/24287239/abort-trap-6-when-running-a-python-script which suggests that it may be a library-versioning issue/incompatibility on Darwin?
