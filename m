From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coc-nvim (and other plugins in NeoVim) not working after latest update on unstable
Date: Fri, 17 Sep 2021 15:31:00 +0000
Message-ID: <138084.c921888960@nixpkgs.nixlore.dev>
In-Reply-To: <138084@nixpkgs.nixlore.dev>
References: <138084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138084#issuecomment-921888960
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged that MR but indeed it does not fix the vim-plug issue. I've tried starting the binary built with
```
neovim.override {
    configure = {
            # Use the default plugin list shipped with nixpkgs
            plug.plugins = with pkgs.vimPlugins; [
               coc-nvim
               gruvbox
            ];
    };
}
```
and I see `[coc.nvim] "node" is not executable, checkout https://nodejs.org/en/download/(B` which looks correct since the wrapper has `withNodeJs ? false` as default and there doesn't seem to be any override to provide node when installing coc-nvim anyway.
