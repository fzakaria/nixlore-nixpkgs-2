From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: fixes attributes being ignored
Date: Thu, 27 Apr 2023 13:56:50 +0000
Message-ID: <228023.rc1179204211@nixpkgs.nixlore.dev>
In-Reply-To: <228023.rc1177959193@nixpkgs.nixlore.dev>
References: <228023@nixpkgs.nixlore.dev> <228023.rc1177959193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228023#discussion_r1179204211
X-GitHub-Login: teto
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

indeed :o  was naively hoping for a recursive update but the // overrides env ofc :'(
