From: "DrRuhe" <DrRuhe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: gtoolkit
Date: Tue, 13 Jun 2023 12:15:59 +0000
Message-ID: <235084.c1589187778@nixpkgs.nixlore.dev>
In-Reply-To: <235084@nixpkgs.nixlore.dev>
References: <235084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235084#issuecomment-1589187778
X-GitHub-Login: DrRuhe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alistair on the Discord provided this shell.nix content:
```nix
{ pkgs ? import <nixpkgs> { } }:

(pkgs.buildFHSUserEnv {
  name = "gt-fhs";
  targetPkgs = pkgs: (with pkgs; [ gtk3 glib xorg.libX11 pkgs.openssl_1_1 pkgs.cairo pkgs.libglvnd fontconfig freetype pkgs.xorg.libxcb pkgs.xorg.libXrender pkgs.xorg.libXext pkgs.libuuid dbus pkgs.xorg.libXcursor pkgs.xorg.libXrandr pkgs.xorg.libXi ]);
  multiPkgs = pkgs: (with pkgs; [ gtk3 glib ]);
  runScript = "bash";
}).env
```
