From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Refactor platformio fix ide
Date: Sat, 09 Dec 2023 03:12:59 +0000
Message-ID: <237313.c1848198106@nixpkgs.nixlore.dev>
In-Reply-To: <237313@nixpkgs.nixlore.dev>
References: <237313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237313#issuecomment-1848198106
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this! I don’t really have the expertise to help land this, but with this patch I can now use platformio with vscode to build a rp2040 project. I had to tweak [my shell.nix](https://github.com/delan/usb3sun/blob/c8a3786b60b245ccf6c58f40216bc1e69bc3f3a5/shell.nix) slightly due to #263201:

```nix
{ pkgs ? import (builtins.fetchTarball {
    # NixOS/nixpkgs#237313 = ppenguin:refactor-platformio-fix-ide
    url = "https://github.com/NixOS/nixpkgs/archive/3592b10a67b518700002f1577e301d73905704fe.tar.gz";
  }) {},
}:
let
  envname = "platformio-fhs";
  mypython = pkgs.python3.withPackages (ps: with ps; [ platformio ]);
in
(pkgs.buildFHSUserEnv {
  name = envname;
  targetPkgs = pkgs: (with pkgs; [
    platformio-core
    mypython
  ]);
  # NixOS/nixpkgs#263201, NixOS/nixpkgs#262775, NixOS/nixpkgs#262080
  runScript = "env LD_LIBRARY_PATH= bash";
}).env
```

I’ve updated [the wiki](https://nixos.wiki/index.php?title=Platformio&oldid=10699) in the meantime.
