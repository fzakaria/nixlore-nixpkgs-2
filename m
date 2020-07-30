From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell generic builder is strict in all the optionalAttrs
Date: Thu, 30 Jul 2020 17:05:44 +0000
Message-ID: <94246.c666529159@nixpkgs.nixlore.dev>
In-Reply-To: <94246@nixpkgs.nixlore.dev>
References: <94246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94246#issuecomment-666529159
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that the example I distilled to present was to build the `ghc8101` package set itself, which doesn't actually make sense. A better example would have been to build the `ghc8101.cryptol` package (as an example of one that provides a phase with a quoted broken package in it)

### Corrected To Reproduce

```
$ [tyson@tux:~/nixpkgs]$ nix build -I nixpkgs=. --argstr crossSystem powerpc64le-linux nixpkgs.haskell.packages.ghc8101.cryptol
error: Package ‘z3-4.8.7’ in /home/tyson/nixpkgs/pkgs/applications/science/logic/z3/default.nix:36 is not supported on ‘powerpc64le-linux’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

### Corrected Expected behavior

The `cryptol` package is marked as broken, so there should be a message to this effect.
