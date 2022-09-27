From: "nrdsp" <nrdsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Vite
Date: Tue, 27 Sep 2022 14:22:32 +0000
Message-ID: <180966.c1259584193@nixpkgs.nixlore.dev>
In-Reply-To: <180966@nixpkgs.nixlore.dev>
References: <180966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180966#issuecomment-1259584193
X-GitHub-Login: nrdsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people new to nix, I've since used Vite by first getting node and optionally yarn in a `shell.nix`:
```
{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  buildInputs = with pkgs; [ 
    nodejs-16_x
    yarn
   ];
}
```
And .envrc with the one liner `use nix` to load the environment automatically when entering the project directory (More info [here](https://nixos.wiki/wiki/Development_environment_with_nix-shell)). Then add vite as you would with npm or yarn: `yarn add vite`.

Notice that you won't be able to add `nodePackages.vite` to the `buildInputs` above as it's not yet in the nixpkgs.
