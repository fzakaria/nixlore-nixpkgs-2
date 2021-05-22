From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callHackageDirect of package leads to infinite recursion
Date: Sat, 22 May 2021 11:09:01 +0000
Message-ID: <123913.c846392627@nixpkgs.nixlore.dev>
In-Reply-To: <123913@nixpkgs.nixlore.dev>
References: <123913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123913#issuecomment-846392627
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is a known issue:

https://github.com/NixOS/nixpkgs/blob/b76684aff76b2174cfb31aabacf1763b7835cdd7/pkgs/development/haskell-modules/configuration-nix.nix#L614

This expression works (note that `quickspec-2.1.5` pins `twee-lib` at `2.2`, so I fixed that as well):

```
let
  # latest master commit from 2021-05-21
  pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/26b8f68c2de476644b09727746adede89cefe995.tar.gz") { };

  haskell = pkgs.haskellPackages.extend (final: prev: {
    twee-lib = final.callHackageDirect
      {
        pkg = "twee-lib";
        ver = "2.2";
        sha256 = "sha256-fZ6afRMZVDElHDRegVy7eG6LSpunoXtjgqKDGPQXHlg=";
      }
      { };
    quickspec = final.callHackageDirect
      {
        pkg = "quickspec";
        ver = "2.1.5";
        sha256 = "085iqcpy8wwnml26nf459w3cm0vvsm38wq86wxmdkh5ws3l86sys";
      }
      { };
  });

in
haskell.quickspec
```
