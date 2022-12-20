From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: add ChatGPT.nvim
Date: Tue, 20 Dec 2022 21:10:39 +0000
Message-ID: <206938.c1360254350@nixpkgs.nixlore.dev>
In-Reply-To: <206938@nixpkgs.nixlore.dev>
References: <206938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206938#issuecomment-1360254350
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to start neovim with this with no issues
```nix
{
  inputs = {
    nixpkgs.url = "github:PrimaMateria/nixpkgs/vimPlugins-add-chatgptnvim";
  };

  outputs = { self, nixpkgs }:
    let
      inherit (nixpkgs.lib) genAttrs systems;
    in
    {
      packages = genAttrs systems.flakeExposed (system: {
        default = with nixpkgs.legacyPackages.${system}; neovim.override {
          configure = {
            customRC = ''
              lua require("chatgpt").setup({ })
            '';
            packages.all.start = with vimPlugins; [ ChatGPT-nvim ];
          };
        };
      });
    };
}
```
