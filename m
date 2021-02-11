From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: fix lua paths
Date: Thu, 11 Feb 2021 11:02:32 +0000
Message-ID: <108511.rc574412892@nixpkgs.nixlore.dev>
In-Reply-To: <108511.rc574328388@nixpkgs.nixlore.dev>
References: <108511@nixpkgs.nixlore.dev> <108511.rc574328388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108511#discussion_r574412892
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -126,10 +126,13 @@ let
>      </IfModule>
>    '';
> 
> -  luaSetPaths = ''
> +  luaSetPaths = let
> +    luaversion = cfg.package.lua5.lua.luaversion or cfg.package.lua5.luaversion;

updated
