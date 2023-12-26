From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix multiple issues with lldb 15-17
Date: Tue, 26 Dec 2023 10:25:48 +0000
Message-ID: <252015.c1869439851@nixpkgs.nixlore.dev>
In-Reply-To: <252015@nixpkgs.nixlore.dev>
References: <252015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252015#issuecomment-1869439851
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the sake of all things good and sacred, we *HAVE* to get this merged!

In the meantime, this fixed LLDB can be applied by using a flake, although you'll have to compile LLDB during the first build:

```
{
  description = "Assembly development environment";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    lldb-fix.url = "github:Itaros/nixpkgs/sideport-lldb-1x";
  };

  outputs = { self, nixpkgs, lldb-fix }:
    let
      allSystems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
    
      forAllSystems = f: nixpkgs.lib.genAttrs allSystems (system: f {
        pkgs = import nixpkgs { inherit system; };
        lldb-pkgs = import lldb-fix { inherit system; };
      });
    in { 
      devShell = forAllSystems
        ({ pkgs, lldb-pkgs }:
          pkgs.mkShell {
            packages = [
              pkgs.yasm
              pkgs.mold
              lldb-pkgs.lldb_17 
            ]; 
        }); 
    };
}
```


This can then be used with the `nix develop` command, or the better alternative of [nix-direnv](https://github.com/nix-community/nix-direnv), to temporarily enter an environment where all things are well in the world.
