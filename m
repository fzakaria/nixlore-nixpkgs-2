From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odig: Init at 0.0.9
Date: Wed, 05 Jul 2023 07:47:06 +0000
Message-ID: <241493.c1621218406@nixpkgs.nixlore.dev>
In-Reply-To: <241493@nixpkgs.nixlore.dev>
References: <241493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241493#issuecomment-1621218406
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's named after `buildDunePackage` and `buildOasisPackage`. Dune, oasis and topkg all being build systems. It's also the case in other parts of nixpkgs: `buildPythonPackage`, `buildNodePackage`.
This one can't be argued.

The "build" term comes from that it override the "builder" of a derivation ?

To prove that it's useful, first there's the popularity of `buildDunePackage`. Then, this is the description of the `fpath` library:

```nix
{ stdenv, lib, fetchurl, ocaml, findlib, ocamlbuild, topkg, astring }:

if lib.versionOlder ocaml.version "4.03"
then throw "fpath is not available for OCaml ${ocaml.version}"
else

stdenv.mkDerivation rec {
  pname = "ocaml${ocaml.version}-fpath";
  version = "0.7.3";

  src = fetchurl {
    url = "https://erratique.ch/software/fpath/releases/fpath-${version}.tbz";
    sha256 = "03z7mj0sqdz465rc4drj1gr88l9q3nfs374yssvdjdyhjbqqzc0j";
  };

  nativeBuildInputs = [ ocaml findlib ocamlbuild topkg ];
  buildInputs = [ topkg ];

  propagatedBuildInputs = [ astring ];

  strictDeps = true;

  inherit (topkg) buildPhase installPhase;

  meta = {
    description = "An OCaml module for handling file system paths with POSIX and Windows conventions";
    homepage = "https://erratique.ch/software/fpath";
    license = lib.licenses.isc;
    maintainers = [ lib.maintainers.vbgl ];
    inherit (ocaml.meta) platforms;
  };
}
```

This is with the new function:

```nix
{ lib, buildTopkgPackage, fetchurl, astring }:

buildTopkgPackage rec {
  pname = "fpath";
  version = "0.7.3";

  minimalOCamlVersion = "4.03";

  src = fetchurl {
    url = "https://erratique.ch/software/fpath/releases/fpath-${version}.tbz";
    sha256 = "03z7mj0sqdz465rc4drj1gr88l9q3nfs374yssvdjdyhjbqqzc0j";
  };

  propagatedBuildInputs = [ astring ];

  meta = {
    description = "An OCaml module for handling file system paths with POSIX and Windows conventions";
    homepage = "https://erratique.ch/software/fpath";
    license = lib.licenses.isc;
    maintainers = [ lib.maintainers.vbgl ];
  };
}
```

Many things are automated away: derivation name, topkg related inputs, build/install commands, `meta.platforms`, small things like `strictDeps`.
