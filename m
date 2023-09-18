From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: remove reference to `nix-env` from fixupPhase/separateDebugInfo
Date: Mon, 18 Sep 2023 15:34:15 +0000
Message-ID: <255130.c1723724719@nixpkgs.nixlore.dev>
In-Reply-To: <255130@nixpkgs.nixlore.dev>
References: <255130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255130#issuecomment-1723724719
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This `shell.nix` contains the building blocks to make a complete dev shell example:

```.nix
let
  pkgs = import ./. {
    config = {};
    overlays = [];
  };

  myDebugInfoDirs = pkgs.symlinkJoin {
    name = "myDebugInfoDirs";
    paths = [ pkgs.python3.debug ];
  };
in
  pkgs.mkShell {

    NIX_DEBUG_INFO_DIRS = "${pkgs.lib.getLib myDebugInfoDirs}/lib/debug";

    packages = [
      pkgs.gdb
      pkgs.python3
    ];

    shellHook = ''
        gdb ${pkgs.lib.getBin pkgs.python3}/bin/python3
    '';

    /* # Or this:
    shellHook = ''
        ${pkgs.lib.getBin pkgs.gdb}/bin/gdb ${pkgs.lib.getBin pkgs.python3}/bin/python3
    '';
    */
  }
```
