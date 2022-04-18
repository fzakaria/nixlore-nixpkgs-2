From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.coq_nvim needs aditional handling
Date: Mon, 18 Apr 2022 14:04:16 +0000
Message-ID: <168928.c1101433560@nixpkgs.nixlore.dev>
In-Reply-To: <168928@nixpkgs.nixlore.dev>
References: <168928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168928#issuecomment-1101433560
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont think it would work. Feel free to experiment. The neovim wrapper is low-level, but in neovim/utils.nix one can provide higher-level interfaces.

What I wanted to do is provide an interface similar to home-manager's in `makeNeovimConfig` by passing a list of plugins:
```
    # expects a list of plugin configuration
    # expects { plugin=far-vim; config = "let g:far#source='rg'"; optional = false; }
    , plugins ? []
 ```
 it should be doable then to collect the plugins python dependencies and add them to the python provider of neovim.
