From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: merge equal packages using `outPath` attribute
Date: Sat, 25 Mar 2023 17:19:39 +0000
Message-ID: <223064.c1483874727@nixpkgs.nixlore.dev>
In-Reply-To: <223064@nixpkgs.nixlore.dev>
References: <223064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223064#issuecomment-1483874727
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried the changes to my use case but it seems to fail :(
```
{ pkgs, lib, ... }:{

  services.invoiceplane.sites."localhost".enable = true;

  services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud25;
    hostName = "localhost";
    config.adminpassFile = "${pkgs.writeText "adminpass" "test123"}";
    config.dbtype = "mysql";
    database.createLocally = true;
  };

}
```
```
NIX_PATH=nixpkgs=/home/onny/projects/nixpkgs nixos-shell vm-merge-equal-option.nix
```
```
error: attribute 'outPath' missing

       at /home/onny/projects/nixpkgs/lib/types.nix:473:51:

          472|         # to have any role in the actual contents of the derivation.
          473|         let res = mergeEqualOption loc (map (def: def.outPath) defs);
             |                                                   ^
          474|         in if builtins.isPath res || (builtins.isString res && ! builtins.hasContext res)
(use '--show-trace' to show detailed location information)
```
