From: "basilgood" <basilgood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onedark-vim: Error detected while processing package
Date: Mon, 24 Aug 2020 21:56:23 +0000
Message-ID: <96062.c679386923@nixpkgs.nixlore.dev>
In-Reply-To: <96062@nixpkgs.nixlore.dev>
References: <96062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96062#issuecomment-679386923
X-GitHub-Login: basilgood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Onedark color scheme has installation instructions for vim8 package manager: https://github.com/joshdick/onedark.vim#installation
``` nix
{ pkgs ? import <nixpkgs> { } }:
let
  neovim = pkgs.neovim.override {
    configure = {
      customRC = ''
        packadd! onedark-vim
        colorscheme onedark
      '';
      packages.myVimPackage = with pkgs.vimPlugins; {
        # see examples below how to use custom packages
        opt = [ onedark-vim ];
      };
    };
  };
in
pkgs.mkShell {
  buildInputs = [ neovim ];
}
```
It's not a nixpkgs problem.
