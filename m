From: "OliverOffing" <OliverOffing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add plenary-nvim as a lua dependency
Date: Tue, 07 Feb 2023 22:22:35 +0000
Message-ID: <215183.c1421546984@nixpkgs.nixlore.dev>
In-Reply-To: <215183@nixpkgs.nixlore.dev>
References: <215183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215183#issuecomment-1421546984
X-GitHub-Login: OliverOffing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I have today:

```nix
  {
    typescript = pkgs.vimUtils.buildVimPlugin {
      name = "typescript";
      src = pkgs.fetchFromGitHub {
        owner = "jose-elias-alvarez";
        repo = "typescript.nvim";
        rev = "f66d4472606cb24615dfb7dbc6557e779d177624";
        sha256 = "sha256-PHVY5NJbOGvY9p0F0QNSfMKmAWdqjw1RB0Vspq88qMI=";
      };
      buildInputs = [
        pkgs.luaPackages.plenary-nvim # this actually works but the next error is "can't find module lspconfig"
        pkgs.vimPlugins.nvim-lspconfig # this doesn't work and I can't figure out how to import the `lspconfig` module
      ];
    };
  }
```

How would I go about skipping tests?
