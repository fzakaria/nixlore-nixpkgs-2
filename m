From: "sloane-shark" <sloane-shark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cabal-paths patch for ghc 9.2.x
Date: Wed, 03 Aug 2022 02:04:57 +0000
Message-ID: <184041.c1203399149@nixpkgs.nixlore.dev>
In-Reply-To: <184041@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041#issuecomment-1203399149
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't work out exactly what's going on, but it _seems_ like ...
- regex-rure is *generally* marked as broken in hackage-packages.nix
- configuration-darwin.nix "re"marks it as broken, which is ignored
- configuration-9.2.x.nix marks it as unbroken, which is the final accepted setting

I can update the PR with this commit so someone can maybe take a look and see if I am missing something. Otherwise I could
- leave the PR as-is, which correctly marks the package broken on aarch64-darwin
- drop the broken-marking entirely, and leave that for another PR

edit: i realize i am somewhat assuming that the package will build properly on linux, but is that the case? Is gcc used for C2hs on linux? if not, maybe i could remove the override in configuration-9.2.x.nix to resolve this.
