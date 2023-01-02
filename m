From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.1.15 -> 2.1.40 (fixes #112849) [DRAFT for others to pick up]
Date: Mon, 02 Jan 2023 11:55:38 +0000
Message-ID: <112921.c1368880306@nixpkgs.nixlore.dev>
In-Reply-To: <112921@nixpkgs.nixlore.dev>
References: <112921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112921#issuecomment-1368880306
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More than a year later, spurred by the discussion happening in NixOS/nixpkgs#78449, I decided to start investing a little bit of my free time on this, again. The latest versions of Anki have switched build system to a combination of a custom meta-builder written in Rust + Ninja.

For now, I just started writing a Nix expression that goes like this:
```
{ lib, stdenv, fetchurl
, ninja
, openssl
, pkg-config
, python39
, rustPlatform
, symlinkJoin
}:

let
  pname = "anki";
  version = "2.1.55";

  src = fetchurl {
    url = "https://github.com/ankitects/anki/archive/refs/tags/${version}.tar.gz";
    sha256 = "sha256-H/DMMWZBFSTlf6qauT2hbkOXXKb2KXsx+Y7LSwvfnjI=";
  };

  cargoLock = {
    lockFile = ./Cargo.lock;
    outputHashes = {
      "csv-1.1.6" = "122i931b8bjr0z7rk05axj705gc60rlnx1dfgj48z44mydyvrgf3";
      "hyper-timeout-0.4.1" = "0p5xbz1v9j1vym0xpddnrl93kfj7285svs08h2a2mvc4x9vgwkdc";
      "linkcheck-0.4.1-alpha.0" = "0qp0ljjagzmkiiypdas1i5scwccp09nmsjv4azpjxxynh7r2cahn";
      "pct-str-1.1.0" = "155rvwmzrv18fb09z59n72rwswlyr87fgv5kq3ylm7830y3a9wzb";
      "reqwest-0.11.3" = "0ki3gf34hgq74cfhjbgqr041xdixr5m5amk21l223ixzacp4xk54";
      "tokio-io-timeout-1.1.1" = "19gaqv9gd1spdmlhplyf1krcvfaj3qdrj9nr5lqj5rh1xi3khkm9";
    };
  };

  python = python39;

  # The runner is responsible for running the build
  anki-runner = rustPlatform.buildRustPackage {
    pname = "anki-build-runner";
    inherit version src cargoLock;

    buildAndTestSubdir = "build/runner";

    nativeBuildInputs = [ pkg-config ];
    buildInputs = [ openssl ];

    doCheck = false;
  };

  # The configurator generates the build.ninja
  anki-configurator = rustPlatform.buildRustPackage {
    pname = "anki-build-configurator";
    inherit version src cargoLock;

    buildAndTestSubdir = "build/configure";

    doCheck = false;
  };

  # Compose a derivation for the meta-build system
  anki-build-system = symlinkJoin {
    name = "anki-build-system-${version}";
    paths = [
      anki-runner
      anki-configurator
    ];
  };
in stdenv.mkDerivation {
  inherit pname version src;

  nativeBuildInputs = [ anki-build-system ];

  # Activate optimizations
  RELEASE = "1";

  # Use the Python interpreter from Nixpkgs, otherwise the build system will try
  # to download it
  PYTHON_BINARY = "${python}/bin/python";

  buildPhase = ''
    ${anki-build-system}/bin/runner;
  '';
}
```

I noticed that by setting certain environment variables, some of the build steps that automatically download stuff are inhibited. I guess our best bet is to generate a sane `build.ninja` by toying around with the custom meta-builder, and then invoke our Ninja hooks on that.

For now, consider my new efforts even less than a draft. I can't promise I will be able to commit my time to this on a stable basis.
