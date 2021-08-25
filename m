From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't recompile xmonad.
Date: Wed, 25 Aug 2021 07:39:25 +0000
Message-ID: <133455.c905260360@nixpkgs.nixlore.dev>
In-Reply-To: <133455@nixpkgs.nixlore.dev>
References: <133455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133455#issuecomment-905260360
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly are you executing (from the command line I guess), just ghci?
Something like
```sh
nix-shell -p 'haskellPackages.ghcWithPackages (ps: with ps; [ xmonad xmonad-contrib ])' --run ghci
```
should work for a local shell.

 Putting a haskell package in `environment.systemPackages` probably does nothing if the package is a library, if I remember correctly.
You *can* make the packages available globally like this though 
```nix
let my-ghc = haskellPackages.ghcWithPackages (ps: with ps; [ xmonad xmonad-contrib ]);
environment.systemPackages = [
  my-ghc
  ...
]
```
If you want additional packages available ("installed") globally, you can add them to the list in the `ghcWithPackages` expression.
