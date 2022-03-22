From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: remove ncurses flag
Date: Tue, 22 Mar 2022 22:56:26 +0000
Message-ID: <164524.rc832693891@nixpkgs.nixlore.dev>
In-Reply-To: <164524.patch.37ddcc687c06@nixpkgs.nixlore.dev>
References: <164524@nixpkgs.nixlore.dev> <164524.patch.37ddcc687c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164524#discussion_r832693891
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -282,7 +282,7 @@ in with passthru; stdenv.mkDerivation {
>  
>    CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);
>    LDFLAGS = concatStringsSep " " (map (p: "-L${getLib p}/lib") buildInputs);
> -  LIBS = "${optionalString (!stdenv.isDarwin) "-lcrypt"} ${optionalString (ncurses != null) "-lncurses"}";
> +  LIBS = "${optionalString (!stdenv.isDarwin) "-lcrypt"}";

Crazy idea: we may even get rid of the entire line.

```suggestion
```

Original:
```console
$ nix-build -A python39
$ ./result/bin/python3.9-config --libs
 -lpthread -ldl -lcrypt -lncurses -lutil -lm -lm
```

with ncurses removed:
```console
$ nix-build -A python39
$ ./result/bin/python3.9-config --libs
 -lpthread -ldl -lcrypt -lutil -lm -lm
```

with ncurses and crypt removed:
```console
$ nix-build -A python39
$ ./result/bin/python3.9-config --libs
 -lcrypt -lpthread -ldl  -lutil -lm -lm
```

This is the same as Debian 11 produces:

```console
$ sudo apt install python3-dev
$ python3-config --libs
 -lcrypt -lpthread -ldl  -lutil -lm -lm
```
