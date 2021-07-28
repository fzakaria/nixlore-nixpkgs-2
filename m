From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: developPackage requires a test-suite
Date: Wed, 28 Jul 2021 13:47:26 +0000
Message-ID: <131744.c888323239@nixpkgs.nixlore.dev>
In-Reply-To: <131744@nixpkgs.nixlore.dev>
References: <131744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131744#issuecomment-888323239
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this on current Nixpkgs `master` with the following nix file, and it looks like the problem doesn't occur:

```nix
let
  # nixpkgs-src = builtins.fetchTarball {
  #   # nixpkgs haskell-updates as of 2021-07-28
  #   url = "https://github.com/NixOS/nixpkgs/archive/95cd2f7a1f7cedaf4fe9b64a9fca8c10afae75b2.tar.gz";
  #   sha256 = "02vxfcpqzlacvgz8khh20ja1y8a4w6xixpcgy8hnr9ik707nam42";
  # };

  nixpkgs-src = builtins.fetchTarball {
    # nixpkgs release-21.05 as of 2021-07-28
    url = "https://github.com/NixOS/nixpkgs/archive/ccd782596c1fdd82ec79ed16707bb117cd9d5d11.tar.gz";
    sha256 = "0sxf09v04ldddx2n87zhxw4lvc2hw068pqwad7c5c0xl6jc99dx1";
  };

  pkgs = import nixpkgs-src { };

in

pkgs.haskellPackages.developPackage {
  name = "amy-test";
  root = ./.;
  modifier = drv:
    pkgs.haskell.lib.addBuildTools
      drv
      [ pkgs.cabal-install
      ];
}
```

My guess is that this is https://github.com/NixOS/nixpkgs/issues/82245, which is sort of fixed by https://github.com/NixOS/nixpkgs/pull/127028.

@mhwombat Would you be willing to backport https://github.com/NixOS/nixpkgs/pull/127028 to the `release-21.05` branch?  (Feel free to ask if you have any questions about how to do the backport.)

cc @expipiplus1
