From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlx-cli: fix darwin build
Date: Thu, 25 Mar 2021 11:17:05 +0000
Message-ID: <117443.rc601379768@nixpkgs.nixlore.dev>
In-Reply-To: <117443.patch.c187d3f0540f@nixpkgs.nixlore.dev>
References: <117443@nixpkgs.nixlore.dev> <117443.patch.c187d3f0540f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117443#discussion_r601379768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/sqlx-cli/default.nix b/pkgs/development/tools/rust/sqlx-cli/default.nix
> @@ -17,7 +17,7 @@ rustPlatform.buildRustPackage rec {
>    cargoBuildFlags = [ "-p sqlx-cli" ];
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ openssl ];
> +  buildInputs = (lib.optional stdenv.isLinux openssl) ++ lib.optionals stdenv.isDarwin [ SystemConfiguration CoreFoundation Security ];

```suggestion
  buildInputs = lib.optionals stdenv.isLinux [ openssl ]
    ++ lib.optionals stdenv.isDarwin [ SystemConfiguration CoreFoundation Security ];
```
