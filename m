From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Javy
Date: Mon, 18 Mar 2024 19:48:54 +0000
Message-ID: <239900.c2004790842@nixpkgs.nixlore.dev>
In-Reply-To: <239900@nixpkgs.nixlore.dev>
References: <239900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239900#issuecomment-2004790842
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried to package it with the following "derivation".

At this stage the build fails with:
> note: the `wasm32-wasi` target may not be installed

which makes sense, but I don't understand how to install it without some external tool like `fenix` or `rust-overlay`.

```nix
{
  fetchFromGitHub,
  rustPlatform,
  pkg-config,
  openssl,
}: let
  version = "unstable-2024-03-05";
in
  rustPlatform.buildRustPackage {
    pname = "javy";
    inherit version;

    src = fetchFromGitHub {
      owner = "bytecodealliance";
      repo = "javy";
      rev = "0a32f865ee17accd38d1b2fe0b8371ee30e4fa5b";
      hash = "sha256-vZXZ+Q/nkDmG6br4B87q7rZZIEWYf4Pdz4Yk7PntV6c=";
    };

    nativeBuildInputs = [pkg-config];

    buildInputs = [openssl];

    buildPhase = ''
      cargo build -p javy-core --target=wasm32-wasi -r
      cargo build -p javy-cli -r
    '';

    cargoHash = "sha256-2cF2SabPU0iqUWwZXjzsUhSvV9vb61mesOmD8lVPEI0=";
  }

```
