From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libredirect: fix on darwin
Date: Fri, 05 Nov 2021 02:31:57 +0000
Message-ID: <144653.c961580525@nixpkgs.nixlore.dev>
In-Reply-To: <144653@nixpkgs.nixlore.dev>
References: <144653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144653#issuecomment-961580525
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `git bisect` on `libredirect` on darwin, below is the results. First bad commit is 5ca02655057bb568f09b3aed4acee44e3f805291
```
$ git bisect log
git bisect start
# bad: [b836d1d6676b6a9ebffabf7435bd3adc13995c6a] Merge pull request #144464 from r-ryantm/auto-update/minio
git bisect bad b836d1d6676b6a9ebffabf7435bd3adc13995c6a
# good: [4a57860df4b0a69fecdf2b0469d4a98f31d8d5ca] Merge pull request #136090 from jakubgs/more-syncthing-options
git bisect good 4a57860df4b0a69fecdf2b0469d4a98f31d8d5ca
# bad: [1645417960138185b7f5db5619a901fceb07f703] Merge pull request #139871 from fabaff/bump-urllib3
git bisect bad 1645417960138185b7f5db5619a901fceb07f703
# skip: [6f3ee459deac73b6d509b6e74a0fb0df78612d57] git: disable flaky test 6421-merge-partial-clone
git bisect skip 6f3ee459deac73b6d509b6e74a0fb0df78612d57
# good: [cfb993f75586757293e884b8403c1ea7ca507dd3] inferno: 0.10.6 -> 0.10.7
git bisect good cfb993f75586757293e884b8403c1ea7ca507dd3
# bad: [4d5f14d5f3123cb4346ee70ebd06c2068f5c16d8] python3Packages.claripy: 9.0.9792 -> 9.0.9947
git bisect bad 4d5f14d5f3123cb4346ee70ebd06c2068f5c16d8
# bad: [3a7e5f6c25155e09f7fe4b9ccb13dde339007377] ipxe: allow to pass options with values
git bisect bad 3a7e5f6c25155e09f7fe4b9ccb13dde339007377
# bad: [4e89f2a6091d2422f20804c603b05395d5f218c2] Merge #137106: knot-dns: 3.1.1 -> 3.1.2
git bisect bad 4e89f2a6091d2422f20804c603b05395d5f218c2
# bad: [ebd5774d272fc52a7ca0da667014f8fec90f6cd8] Duplicated shell-command-plus - manual fixup
git bisect bad ebd5774d272fc52a7ca0da667014f8fec90f6cd8
# bad: [4a4294d74be2c6fdc2041275762a8a1dc7216a0b] vim-plugins.direnv.vim: fix directory for substitution
git bisect bad 4a4294d74be2c6fdc2041275762a8a1dc7216a0b
# good: [717cbf8e7dcd14d97125cc1176d43c5dabc5c933] python38Packages.eventlet: 0.31.1 -> 0.32.0
git bisect good 717cbf8e7dcd14d97125cc1176d43c5dabc5c933
# bad: [1871c113f1d44f8e8922586b333e11d174bd19ca] Merge pull request #124157 from nh2/libredirect-children
git bisect bad 1871c113f1d44f8e8922586b333e11d174bd19ca
# good: [0ecfdfcc60e8dfbfb1df2044aeb8968317d76a05] Merge pull request #136599 from lugray/update_shadowenv
git bisect good 0ecfdfcc60e8dfbfb1df2044aeb8968317d76a05
# good: [0197de93b6cac9b88a71d969aa4802c2a24a47d2] Merge pull request #136671 from primeos/intel-media-driver
git bisect good 0197de93b6cac9b88a71d969aa4802c2a24a47d2
# good: [e0f90f86e9e73668efd7c71fe473db4c318d6798] procs: add changelog to meta
git bisect good e0f90f86e9e73668efd7c71fe473db4c318d6798
# good: [90982af6a14f75b148f98ac6cc09c569b14c0b61] rust-analyzer: 2021-08-23 -> 2021-08-30
git bisect good 90982af6a14f75b148f98ac6cc09c569b14c0b61
# bad: [0afbd6c86a29160386e5386332b65ba707a25340] libredirect: Enable debug symbols
git bisect bad 0afbd6c86a29160386e5386332b65ba707a25340
# bad: [5ca02655057bb568f09b3aed4acee44e3f805291] libredirect: Add missing phase hooks
git bisect bad 5ca02655057bb568f09b3aed4acee44e3f805291
# first bad commit: [5ca02655057bb568f09b3aed4acee44e3f805291] libredirect: Add missing phase hooks
```
