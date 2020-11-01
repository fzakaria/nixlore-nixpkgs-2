From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: add flavor metadata
Date: Sun, 01 Nov 2020 21:36:36 +0000
Message-ID: <102005.c720155526@nixpkgs.nixlore.dev>
In-Reply-To: <102005@nixpkgs.nixlore.dev>
References: <102005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102005#issuecomment-720155526
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this on top of 6330a9a998ea822ea72e0ba208f86a38db5f543a. This is my `test.nix`:
```
let pkgs = import ./. {};
in pkgs.linuxPackagesFor (pkgs.linuxManualConfig {
  inherit (pkgs) stdenv;
  inherit (pkgs.linux) version;
  src = pkgs.linux.src;
  allowImportFromDerivation = false;
  configfile = ./test.nix;
  config = {
    "CONFIG_MODULES" = "y";
  };
})
```
Running `nix-build test.nix` results in:
```
error: --- EvalError ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-build
at: (18041:68) in file: /home/andy/nixpkgs/pkgs/top-level/all-packages.nix

 18040| 
 18041|   linuxPackagesFor = kernel: lib.makeExtensible (self: with self; {
      |                                                                    ^
 18042|     callPackage = newScope self;

attribute 'isHardened' missing
```
