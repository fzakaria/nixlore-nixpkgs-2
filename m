From: "duckpuppy" <duckpuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim missing libstdc++.so.6
Date: Wed, 29 Dec 2021 13:58:03 +0000
Message-ID: <130152.c1002607055@nixpkgs.nixlore.dev>
In-Reply-To: <130152@nixpkgs.nixlore.dev>
References: <130152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130152#issuecomment-1002607055
X-GitHub-Login: duckpuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this problem, and removing `~/.local/share/nvim` and re-installing treesitter parsers does not fix the problem. I'm not on NixOS, but using nixpkgs unstable on Debian 11. Does anybody have any other fixes? Testing a compiled parser with ex. `ldd ~/.local/share/nvim/site/parser/markdown.so` shows:

```
        linux-vdso.so.1 (0x00007ffe107f1000)
        libstdc++.so.6 => /lib/x86_64-linux-gnu/libstdc++.so.6 (0x00007f4a91a6a000)
        libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007f4a918a5000)
        libm.so.6 => /lib/x86_64-linux-gnu/libm.so.6 (0x00007f4a91761000)
        /lib64/ld-linux-x86-64.so.2 (0x00007f4a91d04000)
        libgcc_s.so.1 => /lib/x86_64-linux-gnu/libgcc_s.so.1 (0x00007f4a91747000)
```

All those paths are valid, but I still see issues with using any parser linked against `libstdc++.so.6` and ONLY parsers linked with `libstdc++.so.6`.

I tried just using `nvim-treesitter.withPlugins (plugins: pkgs.tree-sitter.allGrammars)`, but there's query incompatibilities with vim.treesitter right now, specifically with markdown.
