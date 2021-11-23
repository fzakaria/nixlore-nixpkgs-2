From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Revert msize related commits
Date: Tue, 23 Nov 2021 21:51:27 +0000
Message-ID: <147180.c977199152@nixpkgs.nixlore.dev>
In-Reply-To: <147180@nixpkgs.nixlore.dev>
References: <147180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147180#issuecomment-977199152
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`time nix build ".#nixosTests.installer.simple"`

on master
 `10m 53s`


with the revert commits in this pr
`10m 56s`

```git revert --no-commit d1c3a49fdd110aee082467af8e9ae8213613971e 471183f245c3dd85221f5821d570d4fb84c52d5a e2ab6321ed156e0bc9479c118c80db691bff935a ecf388e90b68e1437e124a02a4a7c44f71eaf342```




these 2 commits reverted on master
60c52309689d7a9260035b66e7a7f29f2b92880e
03e8e5848be209ddffa968ebe9de4dafb76bbf4e

`5m 48s`

```git revert --no-commit 03e8e5848be209ddffa968ebe9de4dafb76bbf4e 60c52309689d7a9260035b66e7a7f29f2b92880e```

the most time is still spent on `vm-test-run-installer-simple> machine # copying channel...`
