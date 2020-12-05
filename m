From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Sat, 05 Dec 2020 09:31:28 +0000
Message-ID: <95226.c739152210@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-739152210
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright; thanks to user jonringer, who [figured out](https://discourse.nixos.org/t/how-to-fetch-lfs-enabled-repo-with-fetchfromgithub/5890/13) that the issue was with `git-lfs` needing some configuring, I have managed to write a working `fetchgitLFS` helper. This expression will create the derivation attributes `veloren-voxygen` and `veloren-server-cli` from latest master: 

```nix
{ pkgs, ... }:

let
  fetchgitLFS = args:
    let
      gitconfig = pkgs.writeText "gitconfig" ''
        [filter "lfs"]
          clean = "git-lfs clean -- %f"
          process = "git-lfs filter-process"
          required = true
          smudge = "git-lfs smudge -- %f"
      '';

    in
      (pkgs.fetchgit (args // { leaveDotGit = true; })).overrideAttrs
        (oldAttrs: {
          fetcher = pkgs.writeText "git-lfs.sh" ''
            #! /usr/bin/env bash

            export HOME=$TMPDIR
            mkdir -p $HOME/.config/git/
            cp ${gitconfig} $HOME/.config/git/config

            bash ${oldAttrs.fetcher} $@
          '';

          nativeBuildInputs =
            oldAttrs.nativeBuildInputs or [] ++ [
              pkgs.git-lfs
            ];
        });

  velorenSrc = fetchgitLFS {
    url = "https://gitlab.com/veloren/veloren";
    rev = "20b45a12023739cb9c303f90092868ed526bb931";
    sha256 = "sha256-ncubJuUpGNQGUV0jrQGg0GlLbZGAiIVpvqQ3hUl2zHw=";
  };

in
  import "${velorenSrc}/nix" { system = "x86_64-linux"; }
```

Edit: well it seems master doesn't compile, but that's a separate issue. I'm compiling v0.8.0 now:
```nix
  {
    url = "https://gitlab.com/veloren/veloren";
    rev = "v0.8.0";
    sha256 = "sha256-+hUnIvonRH2f3hLc8+JyVTfBnCmKRTwCXsJXA3krWOU=";
  }
```

Edit2:
v0.8.0 doesn't work but it's also missing some commits to the nix files. I'll try a recent commit from master which hopefully compiles.

Edit3:
Apologies to anyone reading my comments via email for using my comments as live documents. I just don't want to spam new ones for every little update, but I also want to spare anyone that's helping from running into obsolete problems.

Anyway, here's a fully working revision (latest commit pre-merge of the campfire regen feature):
```nix
  {
    url = "https://gitlab.com/veloren/veloren";
    rev = "30563f59f3d09115b8b6a7d9fddb6cfb1f842e6a";
    sha256 = "sha256-CgFxZP1aktO4tt9UWMz9NswoBP9Y8NXakHjXQ880Mdw=";
  }
```
