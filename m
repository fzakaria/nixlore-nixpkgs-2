From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary of Haskell package Ormolu is not linked into Haskell environment
Date: Fri, 19 Feb 2021 16:02:26 +0000
Message-ID: <113684.c782169198@nixpkgs.nixlore.dev>
In-Reply-To: <113684@nixpkgs.nixlore.dev>
References: <113684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113684#issuecomment-782169198
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If bin is a separate output, you can refer to it via `ormolu.bin`

This seems to work:
```
nix-shell -p "haskellPackages.ghcWithPackages (ps: with ps; [ ormolu ormolu.bin ])"
```
