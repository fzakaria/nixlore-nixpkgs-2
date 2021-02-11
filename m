From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: fix lua paths
Date: Thu, 11 Feb 2021 08:46:43 +0000
Message-ID: <108511.rc574328007@nixpkgs.nixlore.dev>
In-Reply-To: <108511.rc573608887@nixpkgs.nixlore.dev>
References: <108511@nixpkgs.nixlore.dev> <108511.rc573608887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108511#discussion_r574328007
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -126,10 +126,17 @@ let
> [...]
> +    in
> +  ''
>      <IfModule mod_lua.c>
> -      LuaPackageCPath ${cfg.package.lua5}/lib/lua/${cfg.package.lua5.lua.luaversion}/?.so
> -      LuaPackagePath  ${cfg.package.lua5}/share/lua/${cfg.package.lua5.lua.luaversion}/?.lua
> +      LuaPackageCPath ${cfg.package.lua5}/lib/lua/${luaversion}/?.so
> +      LuaPackagePath  ${cfg.package.lua5}/share/lua/${luaversion}/?.lua
>      </IfModule>

Ok. Now I see the usecase. Can you add this to a comment why this is required?
