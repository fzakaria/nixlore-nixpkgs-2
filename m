From: "hgouni" <hgouni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ELAN Annotation Software
Date: Sun, 02 Oct 2022 01:33:58 +0000
Message-ID: <194016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194016
X-GitHub-Login: hgouni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

ELAN is an application for annotating recordings of human speech with linguistic information, such as phonetic transcriptions.

**Metadata**

* homepage URL: https://archive.mpi.nl/tla/elan
* source URL: https://www.mpi.nl/tools/elan/ELAN_6-4_src.zip
* license: GPL v3, Apache v2
* platforms: linux, darwin

I've currently got this Nix flake, which works for running it:

```nix
{
  description = "ELAN, for linguistic annotation of audio data";

  inputs = {
    nixpkgs.url      = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url  = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShell = pkgs.mkShell {
          buildInputs = [
            pkgs.maven
            pkgs.jdk11
          ];
        };
      }
    );
}
```

As far as I can tell, packaging it requires telling Nix about the dependencies somehow (it's a Maven project), and I'm not entirely sure how to do that. I've consulted the Nixpkgs manual page [here](https://ryantm.github.io/nixpkgs/languages-frameworks/maven/) but it notes that `mvn2nix` is unmaintained, so I'm not sure that that's the best way to go about it. Any help is appreciated!

They also provide a precompiled Debian package [here](https://www.mpi.nl/tools/elan/ELAN_6-4_linux.deb), but would be nice to have Nix build it from source.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194016
