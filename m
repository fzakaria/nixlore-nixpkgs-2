From: "d-johnston-fugro" <d-johnston-fugro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packing Request: grcov
Date: Tue, 07 Dec 2021 02:56:05 +0000
Message-ID: <149209.c987520972@nixpkgs.nixlore.dev>
In-Reply-To: <149209@nixpkgs.nixlore.dev>
References: <149209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149209#issuecomment-987520972
X-GitHub-Login: d-johnston-fugro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got it building with 

```nix
# flake.nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-21.11";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, flake-utils, nixpkgs }: flake-utils.lib.eachDefaultSystem (system:
    let pkgs = nixpkgs.legacyPackages.${system}; in
    {
      defaultPackage = pkgs.callPackage ./package.nix { };
    });
}
```
```nix
# package.nix
{ lib, fetchFromGitHub, rustPlatform }: rustPlatform.buildRustPackage rec {
  pname = "grcov";
  version = "v0.8.2";
  
  doCheck = false;

  src = fetchFromGitHub {
    owner = "mozilla";
    repo = pname;
    rev = version;
    sha256 = "t1Gj5u4MmXPbQ5jmO9Sstn7aXJ6Ge+AnsmmG2GiAGKE=";
  };

  cargoSha256 = "DRAUeDzNUMg0AGrqU1TdrqBZJw4A2o3YJB0MdwwzefQ=";

  meta = with lib; {
    description = "grcov collects and aggregates code coverage information for multiple source files.";
    homepage = "https://github.com/mozilla/grcov";
    license = licenses.mpl20;
  };
}
```
I had to disable running the tests as there's a mix of unit and integration tests, you can run the unit tests with `cargo test --lib` but I'm unsure how to override the test command in the derivation.
