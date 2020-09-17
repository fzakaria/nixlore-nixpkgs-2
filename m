From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim and coc-python: no python interpreter
Date: Thu, 17 Sep 2020 16:43:16 +0000
Message-ID: <98166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98166
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
> A clear and concise description of what the bug is.

The `neovim` with `vimPlugins."coc-python"` in either `configure.packages.myVimPackages.start` or `plug.plugins` doesn't bring python into scope, resulting in

- "No Python interpreter" error message
- A popup repeatedly suggesting to download `pylint`

**To Reproduce**
Steps to reproduce the behavior:
1. Either `home-manager` with `neovim.plugins = [coc-nvim coc-python]`
2. Or `shell.nix` with
```
  with import <nixpkgs> {};

  let
      neovimPythonPackages = p: with p; [
                  jedi
                  flake8
                  black
                  pylint
                 ];
      neovim = pkgs.neovim.override {
                          extraPython3Packages = neovimPythonPackages;
                          withPython3 = true;
                          withNodeJs = true;
                          configure = {
                              customRC = builtins.readFile ~/.config/nixpkgs/nvim-init-template.vim;
                              plug.plugins = with pkgs.vimPlugins;  [
                                  coc-nvim
                                  coc-python
                              ];
                          };
                     };
  in
  mkShell {
      buildInputs = [neovim];
  }
```
3. Execute `nix-shell` in the directory with `shell.nix` (or `home-manager switch`)
4. Visit any python file, `nvim example.py`
5. Check if python is in PATH: `:! which python`
6. Check if e.g. node is in PATH: `:! which node`

**Expected behavior**

> A clear and concise description of what you expected to happen.

4. Editor opens normally
5. Possibly, a path to python (not sure if it should be available with `:!`, but regardless)
6. Possibly, a path to node

**Observed behaviour**

> If applicable, add screenshots to help explain your problem.

4. A popup suggesting to download `pylint`. An error reporting "No Python interpreter"
5. "no python in $PATH"
6. A path to node

**Additional context**
Add any other context about the problem here.

- https://github.com/NixOS/nixpkgs/issues/64560

**Notify maintainers**

@vcunat (found in `vim-plugins/overrides.nix`)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.62, NixOS, 20.09pre242769.61525137fd1 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(serge): `"home-manager, nixpkgs-21.03pre243200.c413f10dafa"`
 - channels(root): `"nixos-20.09pre242769.61525137fd1"`
 - nixpkgs: `/home/serge/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [pkgs.vimPlugins.coc-python, pkgs.neovim]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98166
