From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] treewide: make patch urls reproducible
Date: Mon, 09 Oct 2023 15:51:07 +0000
Message-ID: <258431.r1664797173@nixpkgs.nixlore.dev>
In-Reply-To: <258431@nixpkgs.nixlore.dev>
References: <258431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258431#pullrequestreview-1664797173
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with 

```nix
{ pkgs ? import ./. {}, lib ? pkgs.lib, ... }:
let
  patches = with pkgs; [
    arrpc.patches
    autotrace.patches
    certmgr.patches
    ciel.patches
    freenet.patches
    hub.patches
    kodi.patches
    neomutt.patches
    numatop.patches
    openjpeg.patches
    orthorobot.patches
    pam_p11.patches
    paulstretch.patches
    python3Packages.markdown-macros.patches
    python3Packages.pympler.patches
    python3Packages.rocket-errbot.patches
    python3Packages.sqlalchemy-migrate.patches
    python3Packages.udatetime.patches
    sacd.patches
    vampire.patches
    volnoti.patches
  ];
in lib.pipe patches [
  lib.flatten
  (builtins.filter lib.isDerivation)
  (builtins.map (drv:
    drv.overrideAttrs (old: {
      name = "invalidated-${old.name}";
    })
  ))
]
```

edit: removed docker, since the patch was removed in staging causing a conflig
