From: "mklca" <mklca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: prevent build failure on warnings
Date: Sun, 01 May 2022 16:01:09 +0000
Message-ID: <171151.c1114271813@nixpkgs.nixlore.dev>
In-Reply-To: <171151@nixpkgs.nixlore.dev>
References: <171151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171151#issuecomment-1114271813
X-GitHub-Login: mklca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a baseline X86-64 build the CPU features necessary to trigger a warning failure do not (presently) occur, so this requires some nixpkgs configuration to test (example based on the [wiki](https://nixos.wiki/wiki/Build_flags)):
  ```nix
  let
    pkgs = import <nixpkgs> {
      localSystem = {
        gcc.arch = "skylake";
        gcc.tune = "skylake";
        system = "x86_64-linux";
      };
    };
  in
    pkgs.libxcrypt
```
