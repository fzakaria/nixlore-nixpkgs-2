From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: link `$out/share/vim-plugin/${pname}` to `nvim/site`
Date: Wed, 08 Mar 2023 20:24:59 +0000
Message-ID: <220136.c1460826014@nixpkgs.nixlore.dev>
In-Reply-To: <220136@nixpkgs.nixlore.dev>
References: <220136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220136#issuecomment-1460826014
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really see the benefits of this PR. Why specially handle the path for `nvim` in each packages? These plugins are not specific for neovim, at least `fzf` does not.
If we want to make neovim automatically pick up system-wide `share/vim-plugins`, we can just:
```viml
set runtimepath^=/run/current-system/sw/share/vim-plugins
```
