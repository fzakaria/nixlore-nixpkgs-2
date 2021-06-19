From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua: support static only builds
Date: Sat, 19 Jun 2021 18:01:05 +0000
Message-ID: <127425.rc654823245@nixpkgs.nixlore.dev>
In-Reply-To: <127425.rc654808369@nixpkgs.nixlore.dev>
References: <127425@nixpkgs.nixlore.dev> <127425.rc654808369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127425#discussion_r654823245
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -56,7 +59,12 @@ self = stdenv.mkDerivation rec {
> [...]
>      "RANLIB=${stdenv.cc.targetPrefix}ranlib"
> -  ];
> +  ] ++ (if staticOnly then [
> +    # Lua links with readline wich depends on ncurses. For some reason when
> +    # building pkgsStatic.lua it fails because symbols from ncurses are not
> +    # found. Adding ncurses here fixes the problem.
> +    "MYLIBS=-lncurses"
> +  ] else []);

This will require many rebuilds. I am trying to avoid that. Should I change it anyway?
