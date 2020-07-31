From: "bobismijnnaam" <bobismijnnaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frama-c: No Why3 provers detected
Date: Fri, 31 Jul 2020 15:44:15 +0000
Message-ID: <94344.c667189626@nixpkgs.nixlore.dev>
In-Reply-To: <94344@nixpkgs.nixlore.dev>
References: <94344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94344#issuecomment-667189626
X-GitHub-Login: bobismijnnaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yrashk It indeed seems that frama-c needs to at least update/extend their installation docs.

After some digging in the derivation for Why3 it seems that automatically discovering provers is somewhat supported. For example, the following almost works for use with `nix-shell`:
```
with import <nixpkgs> {};
let
  unstable = import (fetchzip {
    url = https://github.com/NixOS/nixpkgs/archive/d2ba5e2642a2542586176921327586500073670c.zip;
    sha256 = "0q7rswis33g56ppakb2hh7mf5ykc8lhgvcf5m12xs0nxqi2qbwxq";
  }) {};

  my-frama-c = unstable.framac.overrideAttrs (oldAttrs: rec {
    why3 = unstable.why3.passthru.withProvers [ unstable.alt-ergo ];
  });
in 
  stdenv.mkDerivation {
    name = "declarative-frama-c-env";
  
    buildInputs = [
      my-frama-c
    ];
  }
```
Two problems:
1. The why3 solver detection step in the generation does not yet use `--full-config` (see [here](https://github.com/NixOS/nixpkgs/blob/33a876e61955e641bd805b187bf164df60e15644/pkgs/applications/science/logic/why3/with-provers.nix#L22)). So the why3.conf is not generated properly, but this might be an easy fix (I guess just add `--full-config` to the invocation there?).
2. I am not sure if the nix-generated `why3.conf` is automatically used by frama-c, since it seems to be just a random file in the store. But if this is a problem we might be able to address this by wrapping frama-c in a wrapper script that sets WHY3CONFIG to the generated why3.conf.

Maybe if we can get the `withProvers` option to work, it can be included as a separate nixpkgs attribute (`pkgs.framac-altergo`)? Or we can put the `withProvers` option on the wiki for discoverability?
