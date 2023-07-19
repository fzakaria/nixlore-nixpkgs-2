From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc 9.6 - foundation patch doesn't compile
Date: Wed, 19 Jul 2023 19:58:19 +0000
Message-ID: <243984.c1642675120@nixpkgs.nixlore.dev>
In-Reply-To: <243984@nixpkgs.nixlore.dev>
References: <243984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243984#issuecomment-1642675120
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should do it. perhaps you don't apply it properly. also `hprev.foundation` should not need to get any arguments. it's already a drv. 

```nix 
foundation = overrideCabal (drv: { patches = []; }) hsuper.foundation;
```
