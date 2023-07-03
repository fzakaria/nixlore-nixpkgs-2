From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: refactor
Date: Mon, 03 Jul 2023 09:46:50 +0000
Message-ID: <241138.rc1250585123@nixpkgs.nixlore.dev>
In-Reply-To: <241138.patch.90e4770f8133@nixpkgs.nixlore.dev>
References: <241138@nixpkgs.nixlore.dev> <241138.patch.90e4770f8133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241138#discussion_r1250585123
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -43,37 +43,35 @@ rustPlatform.buildRustPackage (
> [...]
>    buildInputs = [ openssl zstd ]
> -    ++ lib.optionals stdenv.isDarwin [ zlib libiconv Libsystem Security ]
> +    ++ lib.optionals stdenv.isDarwin [ zlib Libsystem Security ]
>      ++ lib.optionals (withDefaultFeatures && stdenv.isLinux) [ xorg.libX11 ]
>      ++ lib.optionals (withDefaultFeatures && stdenv.isDarwin) [ AppKit nghttp2 libgit2 ];
>  
> -  buildFeatures = additionalFeatures [ (lib.optional withDefaultFeatures "default") ];
> +  buildNoDefaultFeature = !withDefaultFeatures;

```suggestion
  buildNoDefaultFeatures = !withDefaultFeatures;
```
