From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion in targetPackages.stdenv for LLVM cross targets
Date: Sat, 10 Apr 2021 18:05:16 +0000
Message-ID: <115348.c817180217@nixpkgs.nixlore.dev>
In-Reply-To: <115348@nixpkgs.nixlore.dev>
References: <115348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115348#issuecomment-817180217
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 #119068 fixes the infinite recursion, though it's worth noting I had to modify the example:

```nix
(import ./. {
    localSystem = {
      system = builtins.currentSystem;
      useLLVM = false;
    };
    crossSystem = {
      system = builtins.currentSystem;
      useLLVM = true;
    };
    # because when it uses llvm 7 by default it's broken for some reason?
    crossOverlays = [ (self: super: { stdenv = super.overrideCC super.stdenv self.buildPackages.llvmPackages_10.lldClang; }) ];
}).stdenv.cc
```
