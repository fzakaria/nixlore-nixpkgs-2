From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{ghcWithPackages, ghcWithHoogle}: make overrideable
Date: Thu, 23 Dec 2021 05:13:20 +0000
Message-ID: <146770.r839012410@nixpkgs.nixlore.dev>
In-Reply-To: <146770@nixpkgs.nixlore.dev>
References: <146770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146770#pullrequestreview-839012410
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.  Thanks!

> Make `ghcWithPackages.override { withLLVM = true; } (p: [ ... ])` work

I confirmed this with the following steps:

```console
$ nix-shell -I nixpkgs=./. -p 'haskellPackages.ghcWithPackages.override { useLLVM = true; } (p: [ p.mtl p.conduit ])'
$ ... # create a file example.hs
$ ghc -v -fllvm example.hs
```

Looking at the output of `ghc -v`, I could see that LLVM was successfully being used.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
