From: "RasmusRendal" <RasmusRendal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coc-nvim: Unknown function `coc:float#createNotification`
Date: Tue, 07 Jun 2022 17:06:50 +0000
Message-ID: <176753.c1148939386@nixpkgs.nixlore.dev>
In-Reply-To: <176753@nixpkgs.nixlore.dev>
References: <176753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176753#issuecomment-1148939386
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, you can put `coc-nvim` in opt, and then load it in your vimrc:
```nix
{
    programs.neovim = {
        enable = true;
        withNodeJs = true;
        configure.packages.myVimPackages.opt = with pkgs.vimPlugins; [ coc-nvim ];
        customRC = ":packadd coc.nvim";
    };
}
```
