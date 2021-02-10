From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: fix lua paths
Date: Wed, 10 Feb 2021 20:29:09 +0000
Message-ID: <108511.rc574054205@nixpkgs.nixlore.dev>
In-Reply-To: <108511.rc574025437@nixpkgs.nixlore.dev>
References: <108511@nixpkgs.nixlore.dev> <108511.rc574025437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108511#discussion_r574054205
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -126,10 +126,17 @@ let
> [...]
> 
> -  luaSetPaths = ''
> +  luaSetPaths = let
> +    luaversion =
> +      if builtins.hasAttr "lua" cfg.package.lua5 then
> +        cfg.package.lua5.lua.luaversion
> +      else
> +        cfg.package.lua5.luaversion;

Good suggestion. Thank you. updated.
