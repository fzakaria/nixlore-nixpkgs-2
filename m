From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] Update Haskell package set to LTS 16.2 (plus other fixes)
Date: Fri, 26 Jun 2020 09:09:08 +0000
Message-ID: <91474.c650075886@nixpkgs.nixlore.dev>
In-Reply-To: <91474@nixpkgs.nixlore.dev>
References: <91474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91474#issuecomment-650075886
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When testing updates with `hackage2nix` it seems to add `ConcurrentUtils` which depends on `assert` package and we get:

```nix
"ConcurrentUtils" = callPackage
    ({ mkDerivation, array, assert, atl, base, containers, extra
     , list-extras, monad-loops, monads-tf, parallel, profunctors
     , strict, time, vector
     }: ...)
```

which causes `unexpected ASSERT` error, even noticed by highlighter. I'm not quite sure what's the right way to fix something like this.
