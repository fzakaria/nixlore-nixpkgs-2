From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: YouCompleteMe fails on darwin with programs.vim.plugins
Date: Tue, 23 Feb 2021 22:06:33 +0000
Message-ID: <113238.c784546836@nixpkgs.nixlore.dev>
In-Reply-To: <113238@nixpkgs.nixlore.dev>
References: <113238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113238#issuecomment-784546836
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spease This tracker is about nixpkgs. If you have problems with home-manager or nix-darwin, those need to be reported in their respective trackers.

vim with YouCompleteMe seems to build fine with pure nixpkgs (following the manual https://nixos.org/manual/nixpkgs/stable/#vim):
```nix
with import <nixpkgs> {};
  
vim_configurable.customize {
  name = "vim-with-YouCompleteMe";
  vimrcConfig.packages.myVimPackage = with pkgs.vimPlugins; {
    start = [ YouCompleteMe ];
  };
}
```
