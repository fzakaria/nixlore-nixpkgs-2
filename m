From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.ormolu: fix eval by bumping version
Date: Sun, 19 Feb 2023 23:50:17 +0000
Message-ID: <217238.c1436135189@nixpkgs.nixlore.dev>
In-Reply-To: <217238@nixpkgs.nixlore.dev>
References: <217238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217238#issuecomment-1436135189
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and you can totally fix this in the interim with an overlay. It should work with something like
```
haskell.packages.ghc94.override { overrides = [ (final: prev: { ormolu = final.ormolu_0_5_3_0; })  ]; }
```
