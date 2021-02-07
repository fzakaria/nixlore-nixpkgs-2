From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sun, 07 Feb 2021 16:32:11 +0000
Message-ID: <108562.c774703978@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#issuecomment-774703978
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well done for all the work so far @KarlJoad. Overall this looks good to me though I will not be able to test this thoroughly until the end of the month. I still think though that the commit history could be squashed a bit further. The following could be squashed into one `octave.pkgs: init` IMHO:

```
octave: add predicate to check if a package is an octave package
octave: define self for this derivation
octave-packages: add octavePackages to all-packages.nix
octave-packages: use new requiredOctavePackages build list
octave-packages: write a withPackages function
octave.pkgs: unpack octave packages 
octave.pkgs: use inherit packages (implicitly when possible)
octave.pkgs: use nativeBuildInputs and buildInputs appropriately
octave.pkgs: with stdenv.lib; in meta -> with lib;
octave.pkgs: write buildOctavePackage function
octave.pkgs: write function build environment with octave packages
octave: remove second evaluation of pkgs inside octave's build
octave: start a wrapper.nix, mirroring python's
octave: start working on building environment to use everything with 
octave: start work on top-level file for octave packages
```

You can write some implementation details inside the commit message I guess, but besides that I personally see them all as part of the same thing.

Also this commit:

```
octave.pkgs: change src.url octave.sourceforge -> mirror://sourceforge
```

Could be part of the init's of every new octave package added.
