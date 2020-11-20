From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell builds do not always build/source test dependencies
Date: Fri, 20 Nov 2020 05:35:05 +0000
Message-ID: <104349.c730862120@nixpkgs.nixlore.dev>
In-Reply-To: <104349@nixpkgs.nixlore.dev>
References: <104349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104349#issuecomment-730862120
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @expipiplus1, who I think touched the `shellFor` stuff recently and may...

Heart racing

------

Basically the culprit is this line https://github.com/NixOS/nixpkgs/blob/afe87caf9aa94b0fdc61ccd2c31e201afcceb9c3/pkgs/development/haskell-modules/make-package-set.nix#L442

This uses the mkDerivation which you've overridden here: https://github.com/jkachmar/haskell-nix-repro/blob/fbae41b936f9e789bc38783e05dbbcff2dcebe93/default.nix#L27 which forces the tests to be disabled, in this case for the fake package which `shellFor` has constructed.
