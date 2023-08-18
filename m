From: "I-Want-ToBelieve" <I-Want-ToBelieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: rkvm: Virtual KVM switch for Linux machines
Date: Fri, 18 Aug 2023 21:51:32 +0000
Message-ID: <108276.c1684469447@nixpkgs.nixlore.dev>
In-Reply-To: <108276@nixpkgs.nixlore.dev>
References: <108276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108276#issuecomment-1684469447
X-GitHub-Login: I-Want-ToBelieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

default.nix
```nix
{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  libevdev,
  openssl,
  llvmPackages,
  linuxHeaders,
}:
rustPlatform.buildRustPackage rec {
  pname = "rkvm";
  version = "0.3.3";

  # src = fetchFromGitHub {
  #   owner = "htrefil";
  #   repo = "rkvm";
  #   rev = "master";
  #   hash = "";
  # };

  src = ./.;

  cargoLock = {
    lockFile = ./Cargo.lock;
    outputHashes = {
    };
  };

  nativeBuildInputs = [llvmPackages.clang pkg-config];

  buildInputs = [libevdev openssl linuxHeaders];

  LIBCLANG_PATH = lib.makeLibraryPath [llvmPackages.libclang];

  # The libevdev bindings preserve comments from libev, some of which
  # contain indentation which Cargo tries to interpret as doc tests.
  doCheck = false;

  meta = with lib; {
    description = "Virtual KVM switch for Linux machines";
    homepage = "https://github.com/htrefil/rkvm";
    license = licenses.mit;
    maintainers = with maintainers; [colemickens];
    platforms = platforms.linux;
  };
}
```
build:
```nix
nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'
```
please see:
https://github.com/htrefil/rkvm/compare/master...I-Want-ToBelieve:rkvm:master
