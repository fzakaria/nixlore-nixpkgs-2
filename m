From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.galaxyline-nvim: init at 2020-12-14
Date: Tue, 15 Dec 2020 09:08:03 +0000
Message-ID: <106931.c745154654@nixpkgs.nixlore.dev>
In-Reply-To: <106931@nixpkgs.nixlore.dev>
References: <106931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106931#issuecomment-745154654
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention that this plugin requires neovim 0.5. I see many plugins on nixpkgs that also require 0.5, and I assumed that it would be ok to add this plugin too.

I'm not sure why the OfBorg failed, maybe because I'm not a trusted user?

In any case, if you want to test it with 0.5, is relatively easy since a flake.nix was added to the neovim repo:
https://github.com/neovim/neovim/blob/82100a6bdb42cec30060d6c991ab78fd2331fa31/contrib/flake.nix

An adapted version of your expression that works:

```nix
# to test it:
# nix-build --no-out-link ./test-nvim.nix --arg pkgs 'import ./nixpkgs {}'
{ pkgs }:
let 
  neovim-nightly = pkgs.neovim-unwrapped.overrideAttrs (oa: {
    version = "master";
    src = pkgs.fetchFromGitHub {
      owner = "neovim";
      repo = "neovim";
      rev = "52e660e8570346d28f5c7f5dde0a5ca9b614a801";
      sha256 = "0swrk1q56ri5bil8sap6nnv2filfch72011bbd7f6yfhhy9gk6nx";
    };

    buildInputs = oa.buildInputs ++ ([
      pkgs.tree-sitter
    ]);

    cmakeFlags = oa.cmakeFlags ++ [
      "-DUSE_BUNDLED=OFF"
    ];
  });
in
pkgs.wrapNeovim neovim-nightly {
  configure = {
    packages.myVimPackage = with pkgs.vimPlugins; {
      start = [ galaxyline-nvim ];
      opt = [ ];
    };
  };
}
```
