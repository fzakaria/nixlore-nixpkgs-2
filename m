From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dogdns: fix build on darwin
Date: Sun, 08 Nov 2020 13:53:23 +0000
Message-ID: <103131.rc519405639@nixpkgs.nixlore.dev>
In-Reply-To: <103131.patch.f4e11121fe4f@nixpkgs.nixlore.dev>
References: <103131@nixpkgs.nixlore.dev> <103131.patch.f4e11121fe4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103131#discussion_r519405639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dogdns/default.nix b/pkgs/tools/networking/dogdns/default.nix
> @@ -16,11 +18,18 @@ rustPlatform.buildRustPackage rec {
> [...]
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ openssl ];
> +  nativeBuildInputs = [ installShellFiles ]
> +    ++ stdenv.lib.optionals stdenv.isLinux [ pkg-config ];
> +  buildInputs = [ ]
> +    ++ stdenv.lib.optionals stdenv.isLinux [ openssl ]

```suggestion
  buildInputs = stdenv.lib.optionals stdenv.isLinux [ openssl ]
```
