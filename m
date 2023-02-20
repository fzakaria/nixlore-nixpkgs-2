From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypy3Packages.bootstrapped-pip fails to build
Date: Mon, 20 Feb 2023 23:10:58 +0000
Message-ID: <150818.c1437657486@nixpkgs.nixlore.dev>
In-Reply-To: <150818@nixpkgs.nixlore.dev>
References: <150818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150818#issuecomment-1437657486
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to the 7.3.7 update. Newer pypy3 versions exhibit the same problem. Our pypy3 package set is clearly unmaintained.
```
eec28b8cfd7923a876fb47af8a0459c1a550fd97 is the first bad commit
commit eec28b8cfd7923a876fb47af8a0459c1a550fd97
Author: Sumner Evans <me@sumnerevans.com>
Date:   Sun Dec 5 12:21:35 2021 -0700

    pypy3: 7.3.5 -> 7.3.7 (#147875)
    
    This adds support for Python 3.8.
    https://www.pypy.org/posts/2021/10/pypy-v737-release.html

 pkgs/development/interpreters/python/default.nix | 10 +++++-----
 pkgs/top-level/all-packages.nix                  |  4 ++-
```
https://github.com/NixOS/nixpkgs/pull/147875

cc @sumnerevans
