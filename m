From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules: use lib.makeSearchPath in shell.nix
Date: Tue, 17 Aug 2021 20:28:28 +0000
Message-ID: <134357.rc690698734@nixpkgs.nixlore.dev>
In-Reply-To: <134357.patch.024414f501fd@nixpkgs.nixlore.dev>
References: <134357@nixpkgs.nixlore.dev> <134357.patch.024414f501fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134357#discussion_r690698734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/shell.nix b/pkgs/development/lisp-modules/shell.nix
> @@ -10,7 +10,28 @@ self = rec {
>      freetds
>      lispPackages.quicklisp-to-nix lispPackages.quicklisp-to-nix-system-info
>    ];
> -  CPATH = "${libfixposix}/include";
> -  LD_LIBRARY_PATH = "${openssl.out}/lib:${fuse}/lib:${libuv}/lib:${libev}/lib:${libmysqlclient}/lib:${libmysqlclient}/lib/mysql:${postgresql.lib}/lib:${sqlite.out}/lib:${libfixposix}/lib:${freetds}/lib:${openssl_lib_marked}/lib:${glib.out}/lib:${gdk-pixbuf}/lib:${cairo}/lib:${pango.out}/lib:${gtk3}/lib:${webkitgtk}/lib:${gobject-introspection}/lib";
> +  CPATH = lib.makeSearchPath "include"
> +    [ libfixposix
> +    ];

```suggestion
  CPATH = lib.makeSearchPath "include" [
    libfixposix
  ];
```
