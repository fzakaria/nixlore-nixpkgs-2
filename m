From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install python27Packages.virtualenv
Date: Sun, 06 Mar 2022 02:37:36 +0000
Message-ID: <162957.c1059881923@nixpkgs.nixlore.dev>
In-Reply-To: <162957@nixpkgs.nixlore.dev>
References: <162957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162957#issuecomment-1059881923
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
let
  pkgs = import (builtins.fetchTarball {
    url = "https://github.com/nixos/nixpkgs/archive/778525fd49bc8a68d9b5b88314b5af1786736c3b.tar.gz";
    sha256 = "0ch84fjna9ybdw47w1c4hgn9fvc3d1f88qdngc66fn0h33rjcwiw";
  }) { };

  python-with-packages = pkgs.python2.withPackages (p: with p; [
    virtualenv
  ]);
in
pkgs.mkShell {
  buildInputs = with pkgs; [
    python-with-packages
  ];
}
```
put this in a `shell.nix` and then run `nix-shell`
