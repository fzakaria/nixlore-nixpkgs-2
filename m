From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/35] Misc static improvements (mainly ocaml and a regression linked to b0b5ef7286dca098f40f5075175105c3c0dfbe05)
Date: Sat, 07 Aug 2021 11:40:28 +0000
Message-ID: <133008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133008
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Bulding static ocaml packages

Most of the PR should be uncontroversial, but there is a change to stdenv linked to a regression in b0b5ef7286dca098f40f5075175105c3c0dfbe05

The gist is `.overrideAttrs (o: { dontAddStaticConfigureFlags = true })` does not work because `o.configureFlags` already contains the faulty flags and they will not be remove any more. You can see this on current nixpkgs with:
```
nix show-derivation $(nix-instantiate . -A pkgsStatic.ocaml-ng.ocamlPackages_4_07.findlib) | jq '.[].env'
```
which has both `dontAddStaticConfigureFlags` set to 1 and `--disable-shared` in `configureFlags`.
(this affects all of ocaml packages)
Proposed solution is to move the logic from nix (which is already complex with all the overrideScope' at play) to bash in stdenv builder.

cc @alyssais for dontAddStaticConfigureFlags and @veprbl for ocaml part.

Tested with
```
nix build -f. {pkgsStatic.,}ocaml-ng.ocamlPackages_4_{06,07,08,09,10,11,12}.{dune_2,ocaml,ocamlgraph}
```

This is a mass rebuild, so please refrain from bikeshedding on spacing as it takes half a day to rebuild.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133008
base-commit: f944bdcffbe89d7092a471b84612c7b7e8559d4c
