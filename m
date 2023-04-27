From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua.lib: use toLua in generateLuarocksConfig
Date: Thu, 27 Apr 2023 20:41:23 +0000
Message-ID: <227714.rc1179655870@nixpkgs.nixlore.dev>
In-Reply-To: <227714.patch.82e9b3f35800@nixpkgs.nixlore.dev>
References: <227714@nixpkgs.nixlore.dev> <227714.patch.82e9b3f35800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227714#discussion_r1179655870
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/lib.nix b/pkgs/development/lua-modules/lib.nix
> @@ -89,58 +90,50 @@ rec {
> [...]
>        externalDepsDirs = map
> -        (x: "'${builtins.toString x}'")
> +        (x: builtins.toString x)
>          (lib.filter (lib.isDerivation) externalDeps);
> -
> -      extraVariablesStr = lib.concatStringsSep "\n "
> -        (lib.mapAttrsToList (k: v: "${k}='${v}';") extraVariables);
>    in ''

why not call toLua here at the upper level ?
