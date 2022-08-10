From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.nfd: init at scm-1
Date: Wed, 10 Aug 2022 00:28:11 +0000
Message-ID: <185715.c1210019818@nixpkgs.nixlore.dev>
In-Reply-To: <185715@nixpkgs.nixlore.dev>
References: <185715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185715#issuecomment-1210019818
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: attribute 'maintainers' missing

       at /home/spencer/.cache/nixpkgs-review/rev-529dd33486090a04909ccf531831f602828b052a/nixpkgs/pkgs/development/lua-modules/nfd/default.nix:39:21:

           38|     license.fullName = "zlib";
           39|     maintainers = [ lib.maintainers.scoder12 ];
             |                     ^
           40|   };

       … while querying the derivation named 'lua5.1-nfd-scm-1'
```

seems to be because of this: 
```nix
callPackage = pkgs.newScope self;
# ...
# helper functions for dealing with LUA_PATH and LUA_CPATH
lib = luaLib;  
```
