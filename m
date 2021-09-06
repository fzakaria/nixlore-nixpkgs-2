From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update SILE to 0.11.0, bump Lua Penlight and Cassowary
Date: Mon, 06 Sep 2021 05:04:00 +0000
Message-ID: <136453.rc702581992@nixpkgs.nixlore.dev>
In-Reply-To: <136453.patch.9d753f27043a@nixpkgs.nixlore.dev>
References: <136453@nixpkgs.nixlore.dev> <136453.patch.9d753f27043a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136453#discussion_r702581992
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -160,25 +160,27 @@ busted = buildLuarocksPackage {
> [...]
>    "leaveDotGit": false
>  }
>   '') ["date" "path"]) ;
>  
>    disabled = (luaOlder "5.1");
>    propagatedBuildInputs = [ lua penlight ];
> +  checkInputs = [ busted busted ];
> +  doCheck = true;

The commit `lua-cassowary: 2.3.1-1 → 2.3.1-2` and the commit `lua-cassowary: Avoid circular check deps with Busted/Penlight` should be a single commit with the title:

```
lua-cassowary: 2.3.1-1 → 2.3.1-2
```
