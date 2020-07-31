From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Customizing vim breaks remembering last file position
Date: Fri, 31 Jul 2020 15:54:22 +0000
Message-ID: <94350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94350
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 20.03, when I use 

```nix
{
  environment.systemPackages = with pkgs; [
    vim
  ];
}
```

vim remembers the last file position when re-opening a file, but when using `vim_configurable.customize { ... }`, it no longer remembers it and upon each file open sets it to the beginning of the file (quite annoying).

Example such configuration from https://nixos.wiki/wiki/Editor_Modes_for_Nix_Files#vim-nix:

```nix
{
  environment.systemPackages = with pkgs; [
    (vim_configurable.customize {
      name = "vim";
      vimrcConfig.packages.mypackage = with pkgs.vimPlugins; {
        start = [ vim-nix ]; # load plugin on startup
      };
    })
  ];
}
```

Similar to #25970, using just `vim_configurable` without `.customize` does not have the issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94350
