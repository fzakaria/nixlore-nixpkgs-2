From: "mariatsji" <mariatsji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHC loadArchive clang++ error on macOS
Date: Wed, 15 Jun 2022 11:56:03 +0000
Message-ID: <149942.c1156378788@nixpkgs.nixlore.dev>
In-Reply-To: <149942@nixpkgs.nixlore.dev>
References: <149942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149942#issuecomment-1156378788
X-GitHub-Login: mariatsji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this patch solved the problem I was having with `cabal build` in a nix-shell using GHC 8.10.7 on darwin:

```
ghc: loadArchive: Neither an archive, nor a fat archive: `/nix/store/cvz17hkb0wpbsyx58l4zcaamqs2bhlmz-clang-wrapper-11.1.0/bin/clang++'
ghc: panic! (the 'impossible' happened)
  (GHC version 8.10.7:
        loadArchive "/nix/store/cvz17hkb0wpbsyx58l4zcaamqs2bhlmz-clang-wrapper-11.1.0/bin/clang++": failed
```
