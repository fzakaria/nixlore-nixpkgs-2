From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3x vs Python3xFull # overlay without effect - e.g. pytorch
Date: Tue, 27 Apr 2021 14:25:08 +0000
Message-ID: <108852.c827648221@nixpkgs.nixlore.dev>
In-Reply-To: <108852@nixpkgs.nixlore.dev>
References: <108852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108852#issuecomment-827648221
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix repl`
copy and paste nix code 

```
overlays = [ ( self: super: {
            python38Full = super.python38Full.override {
            #python38 = super.python38.override {
              packageOverrides = python-self: python-super: {
                pytorch = python-super.pytorch-bin.overrideAttrs (oldAttrs: {
                  pname = "pytorch_bin";
                });
              };
            };
          }) ]
pkgs= import (fetchTarball https://github.com/nixos/nixpkgs/archive/nixpkgs-unstable.tar.gz)  { inherit overlays; } 
# "rev": "502845c3e31ef3de0e424f3fcb09217df2ce6df6"
pkgs.python38Packages.pytorch.pname
```

---

What is missing for you in the example?
How do you write/develop and test nix code?
