From: "karlredman" <karlredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Wed, 12 Feb 2025 19:08:24 +0000
Message-ID: <177375.c2654615834@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-2654615834
X-GitHub-Login: karlredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. This is a quick note for a solution for an issue that is an artifact of the 'expected behavior' described above.

I ran across this issue thread on 2024-02-12 while looking for an answer as to why Home Manager / NixOS was replacing my path for plugins in Vim. This only occurred after I installed `pkgs.fzf`. As it turns out `pkgs.fzf` package contains the vim plugin `fzf.vim` -hence the exact behavior described in this issue thread.

My current configuration for Vim requires that I:
* maintain the vimrc file(s) outside of a centralized configuration -due my use of git sub modules
    * I have not figured out how to properly implement git sub modules with Nix Home Manager (yet)
* keep my vimrc file(s) independent of NixOS/Home-Manager (for now) for legacy and portability
    * I use the same git repo of my Vim configuration across several flavors of Linux, et al.

The issue is that installing `fzf` (for example) installs `fzf.vim` under Nix configuration and that the vim runtime plugin path changes as a side effect. This results in Vim not being able to find my intended .vimrc files, etc.

The solution is to just use `-u <vimrc file path>` when starting Vim/Neovim.

For those using bash or the like I just add the following to my bashrc file (that is managed by Nix):
```sh
export EDITOR="vim -u $HOME/.vimrc"
```
While this is a bit off topic I thought I should leave this here in case someone else comes searching for a quick hack solution to a similar/related/edge-case issue relative to the declarative Nix paradigm.

[Edit]: Note: `pkgs.vim-full` does not have an "unwrapped" version AFAIR
