From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimUtils.buildVimPlugin: prevent building two times
Date: Thu, 29 Sep 2022 16:37:18 +0000
Message-ID: <192733.c1262529992@nixpkgs.nixlore.dev>
In-Reply-To: <192733@nixpkgs.nixlore.dev>
References: <192733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192733#issuecomment-1262529992
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto This is the current behaviour:
``` nix
nix-repl> pkgs.vimPlugins.zoxide-vim.rtp
trace: warning: `rtp` attribute is deprecated, use `outPath` instead.
"/nix/store/r57y0vk3i8q6292mmihdfyd3cx0dp06w-vimplugin-zoxide.vim-2022-06-29"

nix-repl> pkgs.vimPlugins.zoxide-vim.outPath
"/nix/store/r57y0vk3i8q6292mmihdfyd3cx0dp06w-vimplugin-zoxide.vim-2022-06-29"
```

I think we can abandon #193529 now.
