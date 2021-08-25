From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Multiple perl packages
Date: Wed, 25 Aug 2021 15:43:23 +0000
Message-ID: <133753.c905629614@nixpkgs.nixlore.dev>
In-Reply-To: <133753@nixpkgs.nixlore.dev>
References: <133753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133753#issuecomment-905629614
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These additions are to support [openfoodfacts](https://github.com/ngi-nix/openfoodfacts-server) which makes heavy use of mod_perl.

Gotcha - looks useful!

> Wasnt sure what the correct approach was for the modules that upstream stopped supporting, do you reckon that it would be best to keep them local to this SON project? Is there a criteria for adding Perl packages that I should keep in mind?

Putting my CPAN/Perl hat on, I'd typically suggest using an alternative instead - Apache Cassandra or PostgreSQL using JSON types would be in my shortlist. That would be an entirely different project, of course - going well beyond summer! :joy_cat:

I agree with @stigtsp that this will be a good exception to the rule - its also entirely possible to have these new modules in the repo's own `cpan.nix` file in a strategy like this:
```nix
# shell.nix
{ pkgs ? import <nixpkgs> { }  # or import (fetchTarball "...") { } for a truly-pinned dev environment
}:

let
  cpan = builtins.attrValues (callPackage ./cpan.nix {});  # new packages, including EOL ones
in mkShell {
  buildInputs = [
    (perl.withPackages (ps: with ps; [
        # Perl stuff currently in Nixpkgs goes here
    ] ++ cpan))
  ];
}
```
```nix
# cpan.nix
{ perlPackages, lib, fetchurl }:   # add other funcs or symbols as needed

with perlPackages; rec {
  BSON = buildPerlPackage { ... };
  BSONXS = buildPerlPackage { ... };
  MongoDB = buildPerlPackage { ... };
}
```
The nice thing with this approach is this won't have you need to be blocked by Nixpkgs PRs when importing CPAN stuff - you just add your new module into `./cpan.nix`, and when you're ready, just snip it off and move to `perl-packages.nix`.
