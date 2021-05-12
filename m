From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRebar3: use `rebar3 bare compile`
Date: Wed, 12 May 2021 16:36:52 +0000
Message-ID: <122633.c839927373@nixpkgs.nixlore.dev>
In-Reply-To: <122633@nixpkgs.nixlore.dev>
References: <122633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122633#issuecomment-839927373
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some test expressions:
includes.nix
This tests compiling code that uses `-include_lib` from a dependency
```
{ pkgs ? import <nixpkgs> { } }:
with pkgs;
let
  cowboyDeps = {
    ranch = fetchFromGitHub {
      owner = "ninenines";
      repo = "ranch";
      rev = "a692f44567034dacf5efcaa24a24183788594eb7";
      sha256 = "03naawrq8qpv9al915didl4aicinj79f067isc21dbir0lhn1lgn";
    };
    cowlib = fetchFromGitHub {
      owner = "ninenines";
      repo = "cowlib";
      rev = "e9448e5628c8c1d9083223ff973af8de31a566d1";
      sha256 = "1j7b602hq9ndh0w3s7jcs923jclmiwfdmbfxaljcra5sl23ydwgf";
    };
  };
  beamDeps = lib.mapAttrsToList (name: src:
    beamPackages.buildRebar3 {
      inherit name src;
      version = "none";
    }) cowboyDeps;
  cowboy = beamPackages.buildRebar3 rec {
    inherit beamDeps;
    name = "cowboy";
    version = "2.8.0";
    src = fetchHex {
      inherit version;
      pkg = name;
      sha256 = "sha256-RkPk+6dKyW1NFSx1gD3m+tCz+l3zVMca/dbL7rFfrIo=";
    };
  };
in mkShell {
  name = "cowboy-shell";
  buildInputs = [ erlang cowboy ];
}
```
nifs.nix
This is just a bunch of modules I could think of that use nifs
```{nix}
{ pkgs ? import <nixpkgs> { } }:
with pkgs;
let
  deps = {
    worker_pool = fetchHex {
      pkg = "worker_pool";
      version = "4.0.3";
      sha256 = "sha256-Lyq/0/ZJMbjfNF1+/oCjV+3HhYSMOTGSJcoyj0S8cZI=";
    };
    metrics = fetchHex {
      pkg = "metrics";
      version = "2.5.0";
      sha256 = "sha256-rgYZOMjDvel9F76aeStj4VweHv/hZZirh6YjhPXzcUs=";
    };
    snappyer = fetchHex {
      pkg = "snappyer";
      version = "1.2.8";
      sha256 = "sha256-NVGOeaKFSLVtj9au4vVl8S9RwtPQU/nPqBfIO+iMTz0=";
    };
    katipo = fetchHex {
      pkg = "katipo";
      version = "1.0.1";
      sha256 = "sha256-j84vFnm76ayQC7On5cUhK8x2fEh6Y7pZSMfISmHvGKI=";
    };
    jiffy = fetchHex {
      pkg = "jiffy";
      version = "1.0.8";
      sha256 = "sha256-+a6Ya6WghU60jPanYZLZNnCG2obCAZfaQwYwvnwIek4=";
    };
    erlexec = fetchHex {
      pkg = "erlexec";
      version = "1.18.11";
      sha256 = "sha256-K6ko8b33TgmMQTRl8QnBC10eE1lWjre/TJn5GsmDuP8=";
    };
    crc32cer = fetchHex {
      pkg = "crc32cer";
      version = "0.1.10";
      sha256 = "sha256-Wx9H79ChtLdBHx814U08jG2m5qKnJeyPLPGrE3A+Xzg=";
    };
  };
  compiled = lib.mapAttrsToList (name: src:
    beamPackages.buildRebar3 {
      inherit name src;
      buildInputs = [ libevent curl ];
      buildPlugins = [ beamPackages.pc ];
      version = "none";
    }) deps;
in mkShell {
  name = "nifs-shell";
  buildInputs = [ erlang ] ++ compiled;
}
```
How I tested:
```sh
$ NIX_PATH=nixpkgs=$NIXPKGS_CHECKOUT nix-shell nifs.nix --run erl
```
For cowboy, I just tested `application:ensure_all_started(cowboy)`. For the nifs, I tested a nif-requiring function from each package and everything seemed to work!
