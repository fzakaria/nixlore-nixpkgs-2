From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: fixes attributes being ignored
Date: Wed, 26 Apr 2023 14:22:35 +0000
Message-ID: <228023.rc1177959193@nixpkgs.nixlore.dev>
In-Reply-To: <228023.patch.ac0e0bd902ac@nixpkgs.nixlore.dev>
References: <228023@nixpkgs.nixlore.dev> <228023.patch.ac0e0bd902ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228023#discussion_r1177959193
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
> @@ -81,13 +81,10 @@ let
>    inherit rockspecVersion;
>  
>    __structuredAttrs = true;
> -  env = {
> -    LUAROCKS_CONFIG="$PWD/${luarocks_config}";
> -  };
> +  env.LUAROCKS_CONFIG="$PWD/${luarocks_config}";

This is a no-op change, it still needs `// attrs.env or { }` in order to not ignore input attributes
