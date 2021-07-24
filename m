From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates: package.cache.lock file "hLock: invalid argument" error with ghc8104 in WSL1
Date: Sat, 24 Jul 2021 17:28:19 +0000
Message-ID: <130731.c886084116@nixpkgs.nixlore.dev>
In-Reply-To: <130731@nixpkgs.nixlore.dev>
References: <130731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130731#issuecomment-886084116
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this on master. (commit 45980bc)

`pkgs.haskell.packages.ghc8104.ghcWithPackages (pkgs: [pkgs.hledger]))`

evaluates to the same thing as

`pkgs.haskellPackages.ghcWithPackages (pkgs: [pkgs.hledger]))`

for me, without any errors. Can you still reproduce this? If so we should compare generated derivations to see if it is a build time problem or an evaluation impurity.

`/nix/store/nvqb18jwjsx9d7r49szvih0882l810q2-ghc-8.10.4-with-packages` is my output path.
