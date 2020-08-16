From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: fix darwin build
Date: Sun, 16 Aug 2020 14:11:15 +0000
Message-ID: <95581.rc471117651@nixpkgs.nixlore.dev>
In-Reply-To: <95581.patch.b12099956c41@nixpkgs.nixlore.dev>
References: <95581@nixpkgs.nixlore.dev> <95581.patch.b12099956c41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95581#discussion_r471117651
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-update/default.nix b/pkgs/tools/package-management/cargo-update/default.nix
> @@ -25,7 +27,7 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ cmake pkg-config ];
>    buildInputs = [ libgit2 libssh2 openssl zlib ]
> -    ++ stdenv.lib.optional stdenv.isDarwin curl;
> +    ++ stdenv.lib.optional stdenv.isDarwin [ curl Security ];

```suggestion
    ++ stdenv.lib.optionals stdenv.isDarwin [ curl Security ];
```
