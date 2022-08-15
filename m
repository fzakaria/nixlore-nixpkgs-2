From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 17:50:57 +0000
Message-ID: <186564.rc945988285@nixpkgs.nixlore.dev>
In-Reply-To: <186564.rc945694400@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.rc945694400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945988285
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cdemu/base.nix b/pkgs/applications/emulators/cdemu/base.nix
> @@ -1,12 +1,12 @@
> [...]
>  stdenv.mkDerivation ( rec {
>    inherit pname version buildInputs;
>    src = fetchurl {
>      url = "mirror://sourceforge/cdemu/${pname}-${version}.tar.xz";
>      sha256 = pkgSha256;
>    };
> -  nativeBuildInputs = [ pkg-config cmake ];
> +  nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ [ pkg-config cmake ];

nope
```
error: attribute 'nativeBuildInputs' missing

       at /nix/store/mzqhdx1sk6qxia1qvw7chvi8bbsjp9py-source/pkgs/applications/emulators/cdemu/base.nix:9:23:

            8|   };
            9|   nativeBuildInputs = attrs.nativeBuildInputs ++ [ pkg-config cmake ];
             |                       ^
           10|   setSourceRoot = ''
«derivation
```

if the `nativeBuildInputs ? []` is removed then 

```
nix-repl> cdemu-client
error: anonymous function at /nix/store/9czmzcsnb3lxk6dk1bv9j238s8yylzfl-source/pkgs/applications/emulators/cdemu/base.nix:2:1 called with unexpected argument 'nativeBuildInputs'

       at /nix/store/9czmzcsnb3lxk6dk1bv9j238s8yylzfl-source/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|
```

adding `...` works, guess I'll do that even though they won't be passed
