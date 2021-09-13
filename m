From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: split helptag generation into a hook
Date: Mon, 13 Sep 2021 14:45:15 +0000
Message-ID: <136601.c918267515@nixpkgs.nixlore.dev>
In-Reply-To: <136601@nixpkgs.nixlore.dev>
References: <136601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136601#issuecomment-918267515
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ha sry, following up on our comment , I then merged a change and when trying on  
 98a9aba0c07b3213a85109ff97589bab4ab0b387
it succeeds I think
```
nix-build -A vimPlugins.telescope-fzy-native-nvim
this path will be fetched (0.00 MiB download, 0.01 MiB unpacked):
  /nix/store/qn46qfmd20rv79j520j7g70jhnz1kwzd-vimplugin-telescope-fzy-native.nvim-2021-04-08
copying path '/nix/store/qn46qfmd20rv79j520j7g70jhnz1kwzd-vimplugin-telescope-fzy-native.nvim-2021-04-08' from 'https://cache.nixos.org'...
/nix/store/qn46qfmd20rv79j520j7g70jhnz1kwzd-vimplugin-telescope-fzy-native.nvim-2021-04-08
```
but while looking at the issue, I found out that parinfer doesn't the rtpPath from vim-utils.nix so it should fail if not a buildtime, at runtime. 
```
pkgs/development/tools/parinfer-rust/default.nix
24:    rtpPath=$out/share/vim-plugins/parinfer-rust
25:    mkdir -p $rtpPath/plugin
27:      plugin/parinfer.vim >$rtpPath/plugin/parinfer.vim
```
