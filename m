From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bump luarocks packages
Date: Sat, 07 Oct 2023 19:43:19 +0000
Message-ID: <258819.rc1349566441@nixpkgs.nixlore.dev>
In-Reply-To: <258819.patch.8b7a6ef57e6d@nixpkgs.nixlore.dev>
References: <258819@nixpkgs.nixlore.dev> <258819.patch.8b7a6ef57e6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258819#discussion_r1349566441
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -270,6 +270,13 @@ with prev;
>    });
>  
>    lua-iconv = prev.lua-iconv.overrideAttrs (oa: {
> +    # rockspec is broken https://github.com/ittner/lua-iconv/issues/8
> +    src = fetchFromGitHub {

This workaround should be obsolete, you can go back to just using the default LuaRock.
