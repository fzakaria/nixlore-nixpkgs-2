From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_tile: Update and use cmake to build mod_tile.so and renderd
Date: Wed, 15 Mar 2023 21:39:05 +0000
Message-ID: <221357.rc1137801306@nixpkgs.nixlore.dev>
In-Reply-To: <221357.patch.40fa259b7e34@nixpkgs.nixlore.dev>
References: <221357@nixpkgs.nixlore.dev> <221357.patch.40fa259b7e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221357#discussion_r1137801306
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_tile/default.nix b/pkgs/servers/http/apache-modules/mod_tile/default.nix
> @@ -1,77 +1,66 @@
> [...]
> -    mv $out${apacheHttpd}/* $out
> -    rm -rf $out/nix
> +  # the install script wants to install mod_tile.so into apache's modules dir
> +  postPatch = ''
> +    sed -i "s|\''${HTTPD_MODULES_DIR}|$out/modules|" CMakeLists.txt
>    '';
>  
> +  NIX_CFLAGS_COMPILE = "-I${glib}/include/glib-2.0 -I${glib.out}/lib/glib-2.0/include";

Those should normally be detected via `.pc` files from `pkg-config` introspection. Can you have a look why `cmake` fails to detect `glibc` as is? Chances are there are other dependencies missing here.
