From: "piotrKantor" <piotrKantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: programs.neovim.configure doesn't work
Date: Sun, 17 Oct 2021 11:34:50 +0000
Message-ID: <141982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141982
X-GitHub-Login: piotrKantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Configuration mentioned in documentation under following link doesn't work.
[the link](https://search.nixos.org/options?channel=21.05&show=programs.neovim.configure&from=0&size=50&sort=relevance&type=packages&query=nvim)

It looks like there is something wrong with escaping in line 63 of [following code](https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/programs/neovim.nix)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add following to your `configuration.nix`
```
programs.neovim.configure = {
    customRC = $'''
    set nu
    " here your custom configuration goes!
    $''';
    packages.myVimPackage = with pkgs.vimPlugins; {
      # loaded on launch
      start = [ fugitive ];
      # manually loadable by calling `:packadd $plugin-name`
      opt = [ ];
    };
  };
```
2. `nixos-rebuild switch`
3. Change `configuration.nix` so that neovim configuration looks as follows:
```
programs.neovim.configure = {
    customRC = ''
    set nu
    " here your custom configuration goes!
    '';
    packages.myVimPackage = with pkgs.vimPlugins; {
      # loaded on launch
      start = [ fugitive ];
      # manually loadable by calling `:packadd $plugin-name`
      opt = [ ];
    };
  };
```
4. `nixos-rebuild switch`
*Now it would rebuild*
5. Open `nvim`, and see that `set nu`didn't work

### Expected behavior
In given example, seeing the line numbers in neovim.

### Notify maintainers
@teto

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141982
