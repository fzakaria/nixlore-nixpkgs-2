From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luarocks: 3.8.0 -> 3.9.0
Date: Mon, 13 Jun 2022 11:45:55 +0000
Message-ID: <176375.c1153815271@nixpkgs.nixlore.dev>
In-Reply-To: <176375@nixpkgs.nixlore.dev>
References: <176375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176375#issuecomment-1153815271
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've squashed a few commits as advised.
A nixpkgs-review gives me
```
16 packages marked as broken and skipped:
lua51Packages.digestif lua51Packages.lmpfrlib lua52Packages.digestif lua52Packages.gitsigns-nvim lua52Packages.lmpfrlib lua53Packages.gitsigns-nvim lua53Packages.ljsyscall lua53Packages.luabitop luaPackages.digestif luaPackages.gitsigns-nvim luaPackages.lmpfrlib luajitPackages.digestif luajitPackages.lmpfrlib luajitPackages.luaffi quvi vimPlugins.coc-imselect

3 packages failed to build:
d-seams luakit vimPlugins.lens-vim

1502 packages built:
```
lens-vim is an upstream bug:
```
       > Error detected while processing command line:
       > E154: Duplicate tag "g:lens#animate" in file /nix/store/9waanx9l6g6a0rskm9anyxnbmm86mw7w-vimplugin-lens.vim-2021-05-30/./doc/lens.txtFailed to build help tags!
```
I am tempted to say it's the same for luakit:
```
       > Generating 'pages/01-authors.html'...
       > Generating 'pages/02-faq.html'...
       > luajit: build-utils/docgen/gen.lua:27: invalid ref '"new-window-decision"'
       > stack traceback:
       >        [C]: in function 'assert'
       >      build-utils/docgen/gen.lua:27: in function <build-utils/docgen/gen.lua:23>
       >     [C]: in function 'gsub'
       >        build-utils/docgen/gen.lua:23: in function 'format_text'
       >       build-utils/docgen/gen.lua:379: in function 'gen'
       >      build-utils/docgen/gen.lua:513: in function 'generate_documentation'
       >   ./build-utils/docgen/makedoc.lua:84: in main chunk
```
d-seams is broken on unstable too so I would like to merge.
