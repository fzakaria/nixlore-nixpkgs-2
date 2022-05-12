From: "zaphar" <zaphar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Thu, 12 May 2022 21:22:07 +0000
Message-ID: <172749.rc871820014@nixpkgs.nixlore.dev>
In-Reply-To: <172749.rc871798118@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev> <172749.rc871798118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#discussion_r871820014
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10251,7 +10251,7 @@ with pkgs;
>    silc_server = callPackage ../servers/silc-server { };
>  
>    sile = callPackage ../tools/typesetting/sile {
> -    lua = lua5_4;
> +    lua = lua5_3;

Hrmmm... Looks like this is the problematic line perhaps? https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lua-modules/generated-packages.nix#L263

cc: @vcunat, I don't want to go messing with that line without understanding it's impact.
