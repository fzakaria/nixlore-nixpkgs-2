From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update SILE to 0.11.0, bump Lua Penlight and Cassowary
Date: Mon, 06 Sep 2021 09:25:22 +0000
Message-ID: <136453.rc702749304@nixpkgs.nixlore.dev>
In-Reply-To: <136453.rc702584252@nixpkgs.nixlore.dev>
References: <136453@nixpkgs.nixlore.dev> <136453.rc702584252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136453#discussion_r702749304
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -160,25 +160,27 @@ busted = buildLuarocksPackage {
> [...]
>    "deepClone": false,
>    "leaveDotGit": false
>  }
>   '') ["date" "path"]) ;
>  
>    disabled = (luaOlder "5.1");
>    propagatedBuildInputs = [ lua penlight ];
> +  checkInputs = [ busted busted ];

no reason especially. I wanted to enable tests in our luarocks packages but could never complete the work (anyone welcome to try :) ). Safest is to set `doCheck = false;` :'(
