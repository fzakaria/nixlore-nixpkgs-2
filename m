From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update SILE to 0.11.0, bump Lua Penlight and Cassowary
Date: Thu, 02 Sep 2021 11:04:16 +0000
Message-ID: <136453.rc700978482@nixpkgs.nixlore.dev>
In-Reply-To: <136453.patch.9d753f27043a@nixpkgs.nixlore.dev>
References: <136453@nixpkgs.nixlore.dev> <136453.patch.9d753f27043a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136453#discussion_r700978482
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

the check mechanism is not well tested running, it triggered an infinite loop on another program, dont hesitate to disable doCheck if that causes any issue.
