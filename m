From: "Revilotom" <Revilotom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coc-styled-components
Date: Thu, 30 Jun 2022 22:45:13 +0000
Message-ID: <179758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179758
X-GitHub-Login: Revilotom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
This is a coc plugin for css syntax error checking for use with the styled-components react library.

I have tried to sort of do this by myself but I have not been successful.
It seems that the plugin is installed and I can find it in the nix store, but for some reason coc does not detect it at all. (When I do `:CocList extensions` it doesn't show up)
I have tried this method with other non coc neovim plugins and it has worked fine so I am assuming some kind of extra configuration is required for coc plugins to work...

Any help would be greatly appreciated.

What I have tried:
```
    let
  styledComponents = pkgs.vimUtils.buildVimPlugin {
    name = "coc-styled-components";
    src = pkgs.fetchFromGitHub {
      owner = "fannheyward";
      repo = "coc-styled-components";
      rev = "917f21a63fedc2c38d1737d727c1dd197aae8a55";
      sha256 = "0rx021lmcb7lm5qp13h8lpiyib50m8sy9swn4yqvhcvbci64byyf";
    };
  };
...
  programs.neovim = {
    enable = true;
    coc = {
      enable = true;
    };
    plugins = with pkgs.vimPlugins; [
      styledComponents
...
```




**Metadata**

* homepage URL: https://github.com/fannheyward/coc-styled-components
* source URL:https://github.com/fannheyward/coc-styled-components
* license: mit
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179758
