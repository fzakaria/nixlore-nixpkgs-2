From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua: support static only builds
Date: Sat, 19 Jun 2021 21:02:37 +0000
Message-ID: <127425.rc654839924@nixpkgs.nixlore.dev>
In-Reply-To: <127425.patch.8f8b8d5000e3@nixpkgs.nixlore.dev>
References: <127425@nixpkgs.nixlore.dev> <127425.patch.8f8b8d5000e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127425#discussion_r654839924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -56,7 +57,12 @@ self = stdenv.mkDerivation rec {
> [...]
>      "RANLIB=${stdenv.cc.targetPrefix}ranlib"
> -  ];
> +  ] ++ (if staticOnly then [
> +    # Lua links with readline wich depends on ncurses. For some reason when
> +    # building pkgsStatic.lua it fails because symbols from ncurses are not
> +    # found. Adding ncurses here fixes the problem.
> +    "MYLIBS=-lncurses"
> +  ] else []);

```suggestion
  ] ++ lib.optionals staticOnly [
    # Lua links with readline wich depends on ncurses. For some reason when
    # building pkgsStatic.lua it fails because symbols from ncurses are not
    # found. Adding ncurses here fixes the problem.
    "MYLIBS=-lncurses"
  ];
```
