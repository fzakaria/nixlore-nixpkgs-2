From: "carletes" <carletes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim and coc-python: no python interpreter
Date: Wed, 11 Nov 2020 09:43:55 +0000
Message-ID: <98166.c725319238@nixpkgs.nixlore.dev>
In-Reply-To: <98166@nixpkgs.nixlore.dev>
References: <98166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98166#issuecomment-725319238
X-GitHub-Login: carletes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try to make sure it's the one you invoke (e.g., as nvim-python3 -m jedi).

@t184256: Thanks for the hint! Yes, I did a `/nix/store/<blahblah>/nvim-python3 -m jedi` in another terminal and it worked (as in `nvim-python3` as able to locate the `jedi` module).

All I had to do then was to set `python.pythonPath` to `pnvim-python3` in my `coc-settings.json` and then everything works.

For `black` and `flake8` I made them accessible to `nvim`'s `PATH by adding them to `extraPackages`, and that seems to do the trick.

To sum up: The following configuration (I use `home-manager` driven from `/etc/nixos/configuration.nix`) works for me:
```nix
# configuration.nix
{
  home-manager = {
    programs = {
      neovim = {
        enable =true;
        withPython3 = true;
        plugins = with pkgs.vimPlugins; [
          coc-nvim
          coc-python
        ];
        extraPackages = with pkgs; [
          (python3.withPackages (ps: with ps; [
            black
            flake8
          ]))
        ];
        extraPython3Packages = (ps: with ps; [
          jedi
        ]);
      };
    };
  };
  xdg.configFile."nvim/coc-settings.json".text = builtins.readFile ./my-coc-settings.json;
}
```
And here are the relevant bits of `my-coc-settings.json`:
```json
{
  "python.formatting.provider": "black",
  "python.jediEnabled": true,
  "python.linting.flake8Enabled": true,
  "python.pythonPath": "nvim-python3"
}
```
