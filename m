From: "x418" <x418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clisp fails to build
Date: Wed, 21 Dec 2022 07:42:34 +0000
Message-ID: <206958.c1360960748@nixpkgs.nixlore.dev>
In-Reply-To: <206958@nixpkgs.nixlore.dev>
References: <206958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206958#issuecomment-1360960748
X-GitHub-Login: x418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone else who is pretty new to NixOS like me, this is how I ended up building texlive (which depends on clisp) using the overlay hint from @jboyens   (Added to `configuration.nix`)
```
  nixpkgs.overlays = [
    (final: prev: {
      clisp = prev.clisp.override {
        # On newer readline8 fails as:
        #  #<FOREIGN-VARIABLE "rl_readline_state" #x...>
        #   does not have the required size or alignment
        readline = pkgs.readline6;
      };
    })
  ];
```
