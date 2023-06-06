From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Browserpass native binary doesn't work
Date: Tue, 06 Jun 2023 08:13:22 +0000
Message-ID: <236074.c1578150918@nixpkgs.nixlore.dev>
In-Reply-To: <236074@nixpkgs.nixlore.dev>
References: <236074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236074#issuecomment-1578150918
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting reveals 2d0df979436efb4dd24fe0ffffe787fd99b6191c as the cause:

  git bisect log```
# bad: [945f0625d549db0fc3e4d05484223cca14698064] Merge pull request #235947 from oneingan/elpa-devel
# good: [794a24afefde85c3e9b533443c4c73cd871f9e3a] aliyun-cli: 3.0.161 -> 3.0.165
git bisect start '945f0625d549db0fc3e4d05484223cca14698064' '794a24afefde85c3e9b533443c4c73cd871f9e3a'
# good: [c0c48b0cfc3e062efcd29970efbb9486139dae31] Merge master into staging-next
git bisect good c0c48b0cfc3e062efcd29970efbb9486139dae31
# bad: [34bf8c7d4747ba1fab5a988b7504e9a67d68c353] Merge pull request #235555 from r-ryantm/auto-update/python310Packages.python-lsp-ruff
git bisect bad 34bf8c7d4747ba1fab5a988b7504e9a67d68c353
# good: [3a84fc3a186a3616a668e4fe88449e140c5fcad2] Merge pull request #235351 from kirillrdy/mgmt
git bisect good 3a84fc3a186a3616a668e4fe88449e140c5fcad2
# good: [2aa950b1dff935b834809dfd4b4e317467798704] Merge pull request #234492 from fabaff/dissect-bump
git bisect good 2aa950b1dff935b834809dfd4b4e317467798704
# good: [649707a0f67c2a71ac1a10d0552557f2323b3697] Merge pull request #235453 from r-ryantm/auto-update/python310Packages.google-cloud-redis
git bisect good 649707a0f67c2a71ac1a10d0552557f2323b3697
# bad: [e3fb99b926f092da1e782bd4635ca00c1dc15f93] Merge pull request #235520 from marsam/update-arti
git bisect bad e3fb99b926f092da1e782bd4635ca00c1dc15f93
# good: [2275754cbbf70cc9448e218024bed2041d6250e3] Merge pull request #218450 from konradmalik/rtx
git bisect good 2275754cbbf70cc9448e218024bed2041d6250e3
# bad: [2bbedef32284e058ef1ba36281aa836e68177986] protonmail-bridge: unpin go
git bisect bad 2bbedef32284e058ef1ba36281aa836e68177986
# good: [d159eb3efb10d6be9facb2e821910bdf56312429] grafana-agent: unpin go
git bisect good d159eb3efb10d6be9facb2e821910bdf56312429
# good: [8874c57f3bc1a47007c148da52acc803a3f1e55b] victoriametrics: unpin go
git bisect good 8874c57f3bc1a47007c148da52acc803a3f1e55b
# bad: [2d0df979436efb4dd24fe0ffffe787fd99b6191c] browserpass: unpin go
git bisect bad 2d0df979436efb4dd24fe0ffffe787fd99b6191c
# good: [3075f52278094b1e73a64bd970236369c7d7e8d4] open-policy-agent: unpin go
git bisect good 3075f52278094b1e73a64bd970236369c7d7e8d4
# first bad commit: [2d0df979436efb4dd24fe0ffffe787fd99b6191c] browserpass: unpin go
  ```
So the build is now completing with Go 1.20, but it has a wrong interpreter `/lib64/ld-linux-x86-64.so.2`.
