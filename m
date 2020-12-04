From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Fri, 04 Dec 2020 13:13:42 +0000
Message-ID: <95226.c738777087@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-738777087
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so far I have this:
```nix
{ pkgs, ... }:

let
  fetchgitLFS = args:
    let
      args' = args // {
        fetchSubmodules = true;
        leaveDotGit = true;
        # deepClone = true;
        postFetch = ''
          cd $out
          git remote add origin ${args.url}
          git lfs install --local
          git lfs fetch
          git lfs checkout
        '';
      };

    in
      (pkgs.fetchgit args').overrideAttrs (oldAttrs: {
        nativeBuildInputs = oldAttrs.nativeBuildInputs or [] ++ [ pkgs.git-lfs ];
      });

  velorenSrc = fetchgitLFS {
    url = "https://gitlab.com/veloren/veloren";
    rev = "30563f59f3d09115b8b6a7d9fddb6cfb1f842e6a";
    sha256 = "sha256-vMl6FmpK7DLa7wtNh+n1H0MS0t6wcFqpDdqbjbFRj2Q=";
  };

  system = "x86_64-linux";

in
  import "${velorenSrc}/nix" { inherit system; }
```
but the problem is that every time I get a different hash, so there's always a mismatch.

Edit: I forgot to check the log. There's this:
```
error: assets/voxygen/audio/ambient/wind.ogg: cannot add to the index - missing --add option?
fatal: Unable to process path assets/voxygen/audio/ambient/wind.ogg
```
A bit silly that the reported error is hash mismatch when something went wrong, but whatever.
