From: "andys8" <andys8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages: multistate-0.8.0.4 broken
Date: Thu, 29 Dec 2022 19:30:53 +0000
Message-ID: <207971.c1367539460@nixpkgs.nixlore.dev>
In-Reply-To: <207971@nixpkgs.nixlore.dev>
References: <207971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207971#issuecomment-1367539460
X-GitHub-Login: andys8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
Setup: Encountered missing or private dependencies:
hspec >=2 && <2.9
```
This is interesting. `multistate` wants `hspec` to have version `< 2.9`.gg

https://github.com/lspitzner/multistate/blob/5179cb21787d488e6049ae6e853cb0c101fd04fd/multistate.cabal#L107

And `haskell-packages.nix` only contains `2.9.7`. Together this won't work.

https://github.com/andys8/nixpkgs/blob/a1f6c65bfc8d640738d4683b62a61b91b7c346d6/pkgs/development/haskell-modules/hackage-packages.nix#L149755

There is already a pull request that would allow `hspec < 2.10` which would solve the issue.

https://github.com/lspitzner/multistate/pull/12
