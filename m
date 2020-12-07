From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opam-file-format: 2.0.0 -> 2.1.2
Date: Mon, 07 Dec 2020 05:52:38 +0000
Message-ID: <106107.rc537248314@nixpkgs.nixlore.dev>
In-Reply-To: <106107.patch.6396d0265b56@nixpkgs.nixlore.dev>
References: <106107@nixpkgs.nixlore.dev> <106107.patch.6396d0265b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106107#discussion_r537248314
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/opam-file-format/default.nix b/pkgs/development/ocaml-modules/opam-file-format/default.nix
> @@ -1,16 +1,23 @@
> [...]
>    };
>  
> +  # fix some compilation errors related to opamParserTypes
> +  # being implementation only since 2.1.0
> +  prePatch = ''
> +    sed -i 's/ocamlc -c/ocamlc -no-alias-deps -opaque -c/' src/Makefile
> +    sed -i 's/ocamlopt -c/ocamlopt -no-alias-deps -opaque -c/' src/Makefile
> +  '';

What about using `substituteInPlace`?
