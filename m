From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaunit: init at 3.4-1
Date: Thu, 04 Aug 2022 08:33:25 +0000
Message-ID: <184892.rc937504149@nixpkgs.nixlore.dev>
In-Reply-To: <184892.rc936623218@nixpkgs.nixlore.dev>
References: <184892@nixpkgs.nixlore.dev> <184892.rc936623218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184892#discussion_r937504149
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -2138,6 +2138,32 @@ buildLuarocksPackage {
> [...]
> +  }).outPath;
> +  src = fetchurl {
> +    url    = "https://github.com/bluebird75/luaunit/releases/download/LUAUNIT_V3_4/rock-luaunit-3.4.zip";
> +    sha256 = "1v8nkiwz2nr242h5cl4af6vmn5gxmn94skps1qhb55ak60j20nvr";
> +  };
> +
> +  disabled = with lua; (luaOlder "5.1") || (luaAtLeast "5.5");
> +  propagatedBuildInputs = [ lua lua ];

Probably, but that's out of scope of this PR I'd say.
