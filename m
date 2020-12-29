From: "wishfort36" <wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicious: 2.3.1 -> 2.5.0
Date: Tue, 29 Dec 2020 19:24:28 +0000
Message-ID: <107192.c752213701@nixpkgs.nixlore.dev>
In-Reply-To: <107192@nixpkgs.nixlore.dev>
References: <107192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107192#issuecomment-752213701
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the filesize changes I get are nowhere near as drastic as the ones you've gotten, it seems that a lot of it is documentation:

    [nix-shell:~/.cache/nixpkgs-review/pr-107192]$ du -sh results/luaPackages.vicious/lib/
    496K    results/luaPackages.vicious/lib/
    
    [nix-shell:~/.cache/nixpkgs-review/pr-107192]$ du -sh results/luaPackages.vicious/lib/lua/5.2/vicious/* | sort -h
    4.0K    results/luaPackages.vicious/lib/lua/5.2/vicious/README.md
    4.0K    results/luaPackages.vicious/lib/lua/5.2/vicious/TODO
    4.0K    results/luaPackages.vicious/lib/lua/5.2/vicious/spawn.lua
    8.0K    results/luaPackages.vicious/lib/lua/5.2/vicious/CHANGELOG.rst
    12K     results/luaPackages.vicious/lib/lua/5.2/vicious/CONTRIBUTING.rst
    12K     results/luaPackages.vicious/lib/lua/5.2/vicious/helpers.lua
    12K     results/luaPackages.vicious/lib/lua/5.2/vicious/init.lua
    12K     results/luaPackages.vicious/lib/lua/5.2/vicious/tools
    16K     results/luaPackages.vicious/lib/lua/5.2/vicious/templates
    20K     results/luaPackages.vicious/lib/lua/5.2/vicious/LICENSE
    92K     results/luaPackages.vicious/lib/lua/5.2/vicious/docs
    96K     results/luaPackages.vicious/lib/lua/5.2/vicious/contrib
    180K    results/luaPackages.vicious/lib/lua/5.2/vicious/widgets

in comparison to

    [/nix/store/ffivi9qkk49n2nwdchj6bnak5v4vzdqs-vicious-2.3.1]$ du -sh .
    356K    .
    
    [/nix/store/ffivi9qkk49n2nwdchj6bnak5v4vzdqs-vicious-2.3.1]$ du -sh lib/lua/5.2/vicious/* | sort -h
    4.0K    lib/lua/5.2/vicious/Changes.md
    4.0K    lib/lua/5.2/vicious/TODO
    8.0K    lib/lua/5.2/vicious/helpers.lua
    8.0K    lib/lua/5.2/vicious/init.lua
    20K     lib/lua/5.2/vicious/LICENSE
    32K     lib/lua/5.2/vicious/README.md
    108K    lib/lua/5.2/vicious/contrib
    144K    lib/lua/5.2/vicious/widgets
