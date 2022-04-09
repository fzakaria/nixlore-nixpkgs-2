From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.pycurl` building failed
Date: Sat, 09 Apr 2022 11:30:38 +0000
Message-ID: <167971.c1093940261@nixpkgs.nixlore.dev>
In-Reply-To: <167971@nixpkgs.nixlore.dev>
References: <167971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167971#issuecomment-1093940261
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After bisecting the error, I get this commit to be responsible:
```
a4bb1d210d0d5f58feea1872321f56a7b186793a is the first bad commit
commit a4bb1d210d0d5f58feea1872321f56a7b186793a
Author: R. Ryantm <ryantm-bot@ryantm.com>
Date:   Tue Mar 8 08:10:18 2022 +0000

    curl: 7.81.0 -> 7.82.0

 pkgs/tools/networking/curl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
bisect run success
```
my bisecting commands:
```
git bisect start b6966d bcd5c8
git bisect run nix build .#python39Packages.pycurl
```
