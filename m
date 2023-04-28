From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neovim: fix runtime.text
Date: Fri, 28 Apr 2023 18:19:41 +0000
Message-ID: <228731.c1527930176@nixpkgs.nixlore.dev>
In-Reply-To: <228731@nixpkgs.nixlore.dev>
References: <228731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228731#issuecomment-1527930176
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick PR, this seems to have fixed the errors I got, and the file is placed in the correct location.

However, neovim doesn't seem to respect the `setlocal shiftwidth=2` I set via
```nix
runtime."ftplugin/markdown.vim".text = ''
  set shiftwidth=2 expandtab
'';
```

This is probably because of the update to neovim 0.9.0, and not this change. `nvim -V` shows it is sourcing `/etc/xdg/nvim/ftplugin/markdown.vim`, so this issue is probably unrelated to this PR.
