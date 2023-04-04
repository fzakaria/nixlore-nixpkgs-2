From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane-backends: fails to find any scanners
Date: Tue, 04 Apr 2023 19:54:37 +0000
Message-ID: <224569.c1496514466@nixpkgs.nixlore.dev>
In-Reply-To: <224569@nixpkgs.nixlore.dev>
References: <224569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224569#issuecomment-1496514466
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce: `scanimage -L` does not list anything. What is weird is that it works on top of https://github.com/NixOS/nixpkgs/pull/216017 but not on your commit anymore e3652e0
I tried to bisect it, but I end up in a staging iteration:
```
$  git bisect log
git bisect start
# status : en attente d'un commit bon et d'un commit mauvais
# bad: [e3652e0735fbec227f342712f180f4f21f0594f2] Merge pull request #218587 from sephii/python-wagtail
git bisect bad e3652e0735fbec227f342712f180f4f21f0594f2
# status : en attente de bon(s) commit(s), un mauvais commit connu
# good: [f0ddf281c593b82a2bd11110e8147ba85a1de70c] sane-backends: 1.1.1 -> 1.2.1
git bisect good f0ddf281c593b82a2bd11110e8147ba85a1de70c
# good: [90ef5c3c337d8d9f0c97e7641ece70a41f6c16a2] Merge pull request #219870 from mweinelt/evcc-0.114.1
git bisect good 90ef5c3c337d8d9f0c97e7641ece70a41f6c16a2
# good: [7dcef0a1e28f55f887e88e545b6f3544b5c375e7] Merge pull request #219777 from r-ryantm/auto-update/tdb
git bisect good 7dcef0a1e28f55f887e88e545b6f3544b5c375e7
# good: [2e4e45290e8a0e178642ae2414de558ecca0041a] Merge pull request #222930 from Ma27/bump-nextcloud
git bisect good 2e4e45290e8a0e178642ae2414de558ecca0041a
# bad: [ca7c52c4f514952d9cb70a20364f93f1a84e8b49] Merge pull request #222762 from Kiskae/nvidia/530.41.03
git bisect bad ca7c52c4f514952d9cb70a20364f93f1a84e8b49
# bad: [07fb9cae4e13da222e9d356d34e990c162f08a51] Merge master into staging-next
git bisect bad 07fb9cae4e13da222e9d356d34e990c162f08a51
# skip: [d970a8103542838477286f0aa5f6b2c2b4d8a630] Merge branch 'staging' into staging-next
git bisect skip d970a8103542838477286f0aa5f6b2c2b4d8a630
# good: [cceff04ce9c2c4cc3eab27a10dd220cc5c381b3d] mongodb-4_2: 4.2.19 -> 4.2.24
git bisect good cceff04ce9c2c4cc3eab27a10dd220cc5c381b3d
# skip: [1fab86929f7df5cdd60bcf65b4c78f4058777a03] nixos/pipewire: spring cleaning
git bisect skip 1fab86929f7df5cdd60bcf65b4c78f4058777a03
# skip: [764dd10ac0d7700d065571c438953a12aea84cf3] iproute2: 6.1.0 -> 6.2.0
git bisect skip 764dd10ac0d7700d065571c438953a12aea84cf3
# good: [89e0570cab7e8858edad5054f0cbb35a104a7d44] Merge pull request #223078 from wegank/scons-latest
git bisect good 89e0570cab7e8858edad5054f0cbb35a104a7d44
# skip: [05aaf0ddc5bdb6cc4e66fd18b0de70a4d06c6e4a] Merge pull request #219465 from erdnaxe/readline-strictdeps
git bisect skip 05aaf0ddc5bdb6cc4e66fd18b0de70a4d06c6e4a
# good: [7590ada96f561c77b9c5b9e564ab684b9eb34d97] liburcu: add changelog to meta
git bisect good 7590ada96f561c77b9c5b9e564ab684b9eb34d97
# good: [8b0faba367f833e9233172860233fe2b7e3eb503] python310Packages.scmrepo: 0.1.16 -> 0.1.17
git bisect good 8b0faba367f833e9233172860233fe2b7e3eb503
# skip: [7060259b5bc782e9630dc1e2122f0b7154259ab6] Merge pull request #219692 from r-ryantm/auto-update/iproute2
git bisect skip 7060259b5bc782e9630dc1e2122f0b7154259ab6
# skip: [00dff290ed9e4938d06403a69aa4083497178643] Merge staging-next into staging
git bisect skip 00dff290ed9e4938d06403a69aa4083497178643
# skip: [52ffebb7a7a6fb1ad2d64e8099451d0cbb281e68] ruby: add strictDeps
git bisect skip 52ffebb7a7a6fb1ad2d64e8099451d0cbb281e68
# skip: [1e5a594e686f5154b706dfab68550f9f3bde675e] spandsp: enableParallelBuilding = true
git bisect skip 1e5a594e686f5154b706dfab68550f9f3bde675e
# skip: [79cfdf110a45c668879686546e36672dced2426c] Merge pull request #219351 from tie/make-bios-bootable
git bisect skip 79cfdf110a45c668879686546e36672dced2426c
```

So the culprit is likely to be another dep, maybe curl because I suspect you use the escl backend?
