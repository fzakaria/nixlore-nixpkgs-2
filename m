From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update SILE to 0.11.0, bump Lua Penlight and Cassowary
Date: Thu, 02 Sep 2021 11:10:10 +0000
Message-ID: <136453.rc700982255@nixpkgs.nixlore.dev>
In-Reply-To: <136453.rc700978482@nixpkgs.nixlore.dev>
References: <136453@nixpkgs.nixlore.dev> <136453.rc700978482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136453#discussion_r700982255
X-GitHub-Login: alerque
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

Hm, that's not entirely surprising, especially in this case. Busted requires Penlight to run and Penlight uses Busted for checks. Cassowary is just a third link in that chain, but it's still a loop. It might be sane to disable checks on everything that uses `busted` right now until it is known that the check mechanism uses a version of busted (pre?)built without running checks itself.
