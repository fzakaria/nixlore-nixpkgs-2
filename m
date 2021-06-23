From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build gcc / qemu on riscv64-embedded
Date: Wed, 23 Jun 2021 20:46:04 +0000
Message-ID: <115799.c867146214@nixpkgs.nixlore.dev>
In-Reply-To: <115799@nixpkgs.nixlore.dev>
References: <115799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115799#issuecomment-867146214
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build worked on nixos unstable with commit `33d42ad7cf2769ce6364ed4e52afa8e9d1439d58`

With
```nix
{ pkgs ? import <nixpkgs> {
    crossSystem =
      let lib = import <nixpkgs/lib>;
      in lib.systems.examples.riscv64-embedded;
  }
}:

with pkgs;

mkShell {
  nativeBuildInputs = [
    buildPackages.buildPackages.qemu
    buildPackages.gdb
    buildPackages.dtc
  ];
}
```
