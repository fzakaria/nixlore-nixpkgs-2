From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctest 0.20.1 is unbroken
Date: Tue, 18 Oct 2022 21:59:30 +0000
Message-ID: <196627.c1283053918@nixpkgs.nixlore.dev>
In-Reply-To: <196627@nixpkgs.nixlore.dev>
References: <196627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196627#issuecomment-1283053918
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reversing changes to derivations is hard, but you can replace the entire compiler specific overlay if you want to:

```nix
haskell.packages.ghc942.override {
  compilerConfig = { pkgs, haskellLib }: self: super: {};
}
```

What you probably want to do is reuse the existing overlay and remove stuff you don't want:

```nix
pkgs.haskell.packages.ghc942.override {
  compilerConfig = { pkgs, haskellLib }@args: self: super:
    builtins.removeAttrs (
      import (pkgs.path + "/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix") args self super
    ) [ "override-I-don't-like" ];
}
```
