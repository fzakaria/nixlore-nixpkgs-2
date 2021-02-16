From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libthai: Fix cross & make multi output
Date: Tue, 16 Feb 2021 20:45:34 +0000
Message-ID: <113332.rc577125262@nixpkgs.nixlore.dev>
In-Reply-To: <113332.patch.24ec79f68897@nixpkgs.nixlore.dev>
References: <113332@nixpkgs.nixlore.dev> <113332.patch.24ec79f68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113332#discussion_r577125262
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libthai/default.nix b/pkgs/development/libraries/libthai/default.nix
> @@ -4,14 +4,16 @@ stdenv.mkDerivation rec {
> [...]
>      url = "https://github.com/tlwg/libthai/releases/download/v${version}/libthai-${version}.tar.xz";
>      sha256 = "04g93bgxrcnay9fglpq2lj9nr7x1xh06i60m7haip8as9dxs3q7z";
>    };
>  
>    strictDeps = true;
>  
> -  nativeBuildInputs = [ installShellFiles libdatrie pkg-config ];
> +  nativeBuildInputs = [ installShellFiles libdatrie.bin pkg-config ];

Does nativeBuildInputs use any other output but .bin in this case?

Anyway:

```suggestion
  nativeBuildInputs = [ installShellFiles (lib.getBin libdatrie) pkg-config ];
```
