From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coc-nvim (and other plugins in NeoVim) not working after latest update on unstable
Date: Fri, 17 Sep 2021 09:42:17 +0000
Message-ID: <138084.c921659537@nixpkgs.nixlore.dev>
In-Reply-To: <138084@nixpkgs.nixlore.dev>
References: <138084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138084#issuecomment-921659537
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there seems to be an issue with vim-plug  but for instance when I run `nix-build -A neovim.tests.run_nvim_with_plug` on https://github.com/NixOS/nixpkgs/pull/137885 , it seems to work fine and the generated vimrc looks ok. I will try with coc-nvim to see if there is a difference.

Until then, you can use vim's native "plugin manager" aka packpath with:
```
neovim.override {
    configure = {
            # Use the default plugin list shipped with nixpkgs
            packages.myPackageDir.plugins = with pkgs.vimPlugins; [
               coc-nvim
               gruvbox
            ];
    };
}
```
