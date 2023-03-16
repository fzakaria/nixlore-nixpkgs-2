From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_tile: Update and use cmake to build mod_tile.so and renderd
Date: Thu, 16 Mar 2023 09:20:20 +0000
Message-ID: <221357.rc1138348782@nixpkgs.nixlore.dev>
In-Reply-To: <221357.rc1138326529@nixpkgs.nixlore.dev>
References: <221357@nixpkgs.nixlore.dev> <221357.rc1138326529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221357#discussion_r1138348782
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_tile/default.nix b/pkgs/servers/http/apache-modules/mod_tile/default.nix
> @@ -1,77 +1,68 @@
> [...]
> +  postPatch = ''
> +    sed -i "s|\''${HTTPD_MODULES_DIR}|$out/modules|" CMakeLists.txt
>    '';
>  
> +  # Although glib is detected in the configure phase, due to nix derivation
> +  # output splitting, there are header files that are in glib's `out` output and
> +  # not in the `dev` output.
> +  NIX_CFLAGS_COMPILE = "-I${glib.out}/lib/glib-2.0/include";

You're right, that does the job! Thank you.
