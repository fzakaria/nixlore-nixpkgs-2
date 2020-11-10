From: "carletes" <carletes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim and coc-python: no python interpreter
Date: Tue, 10 Nov 2020 21:51:21 +0000
Message-ID: <98166.c724988348@nixpkgs.nixlore.dev>
In-Reply-To: <98166@nixpkgs.nixlore.dev>
References: <98166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98166#issuecomment-724988348
X-GitHub-Login: carletes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just a NixOS newbie, so I might be doing something very wrong here, but for `black` and `flake8` the following works for me:

```
# configuration.nix

home-manager = {
  # ..
  programs = {
    neovim = {
      extraPackages = with pkgs; [
        (python3.withPackages (ps: with ps; [
           black
            flake8
        ]))
      ];
```

This seems to install `black` and `flake8` and expose them in the PATH to the Neovim process, so you would not need your `xdg.configFile` hack.

I still have not managed to get `jedi` working, though: Python complains about module `jedi` not being found, even when I add it to the `extraPython3Packages` option.
