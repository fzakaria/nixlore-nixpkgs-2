From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stdenv does not error/warning if $out contains links to /build
Date: Mon, 05 Dec 2022 09:08:50 +0000
Message-ID: <204612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204612
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

One of the proprietary program I'm packaging uses `ln -s` to "install" some binaries. The problem is that the link points to the source in the sandbox, i.e. `/build`, which is not accessible at runtime. Stdenv should give an error, or at least a Warning. I was expecting this to be part of https://nixos.org/manual/nixpkgs/stable/#audit-tmpdir.sh, since the manual states:

> This verifies that no references are left from the install binaries to the directory used to build those binaries. This ensures that the binaries do not need things outside the Nix store. This is currently supported in Linux only. 


but apparently it's not the case.


### Steps To Reproduce

Create 3 files:
`test.sh`
```
#/usr/bin/env bash

echo "hey" 
```

`derivation.nix`:
```
{ lib
, stdenv
, ...
}:

stdenv.mkDerivation rec {
  pname = "";
  version = "";

  src = ./.;

  installPhase = ''
    mkdir -p $out/bin
    ln -s "$PWD/test.sh" $out/bin/
  '';
  
}
```
`flake.nix`
```
{
  description = "A very basic flake";
  outputs = { self, nixpkgs }: {

    packages.x86_64-linux.default = nixpkgs.legacyPackages."x86_64-linux".callPackage ./derivation.nix {};

  };
}
```
Then run `nix build` and observe:
```
tree ./resilt
$ ./result/
└── bin
    └── test.sh -> /build/063bzdpicamjc9z820fkwk0b1s2ay3pg-source/test.sh

1 directory, 1 file
$ ./result/bin/test.sh
zsh: no such file or directory: ./result/bin/test.sh
```

# Maintainers

Sorry, I'm pinging random people editing https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/audit-tmpdir.sh

@Ericson2314 @bjornfor @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204612
