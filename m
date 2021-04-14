From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should ghcWithPackages withLLVM default to true on platforms where ghc requires llvm?
Date: Wed, 14 Apr 2021 18:47:39 +0000
Message-ID: <116235.c819750939@nixpkgs.nixlore.dev>
In-Reply-To: <116235@nixpkgs.nixlore.dev>
References: <116235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116235#issuecomment-819750939
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no documentation mentioning the withLLVM parameter, and it's not clear whether it is possible for the user to override it.

For anyone searching, it is possible to override it - the magic expression is of the form
```Nix
(pkgs.haskellPackages.ghcWithPackages (ps: with ps; [persistent])).override { withLLVM = true; }
```
