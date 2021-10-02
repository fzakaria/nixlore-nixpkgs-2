From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPackages.rls: Fix 1.55 build on Darwin
Date: Sat, 02 Oct 2021 23:11:25 +0000
Message-ID: <140232.rc720740269@nixpkgs.nixlore.dev>
In-Reply-To: <140232.patch.8e32c8992c89@nixpkgs.nixlore.dev>
References: <140232@nixpkgs.nixlore.dev> <140232.patch.8e32c8992c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140232#discussion_r720740269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rls/default.nix b/pkgs/development/compilers/rust/rls/default.nix
> @@ -30,7 +30,7 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ pkg-config cmake makeWrapper ];
>    buildInputs = [ openssh openssl curl zlib libiconv rustPlatform.rust.rustc.llvm ]
> -    ++ (lib.optionals stdenv.isDarwin [ CoreFoundation Security ]);
> +    ++ (lib.optionals stdenv.isDarwin [ CoreFoundation Security SystemConfiguration ]);

```suggestion
    ++ lib.optionals stdenv.isDarwin [ CoreFoundation Security SystemConfiguration ];
```
