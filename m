From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc922.servant-server fails to build
Date: Sun, 03 Jul 2022 19:40:55 +0000
Message-ID: <176423.c1173159788@nixpkgs.nixlore.dev>
In-Reply-To: <176423@nixpkgs.nixlore.dev>
References: <176423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176423#issuecomment-1173159788
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also having this issue with GHC 9.2.3 and removing the patches seems to have fixed:

```nix
pkgs.haskell.packages.ghc923.override {
  overrides = (_: prev: {
    servant-server = prev.servant-server.overrideAttrs (_: { patches = [ ]; });
  });
}
```
