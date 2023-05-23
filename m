From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Tue, 23 May 2023 19:08:08 +0000
Message-ID: <212795.rc1202871995@nixpkgs.nixlore.dev>
In-Reply-To: <212795.patch.f5f80fa89c89@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.patch.f5f80fa89c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1202871995
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -49,11 +51,12 @@ buildPythonPackage rec {
> [...]
> -  ] ++ (with rustPlatform; [ rust.cargo rust.rustc ]);
> +    setuptoolsRustBuildHook
> +    rustc
> +    cargo
> +  ];
>  
> -  buildInputs = [ openssl ]
> +  buildInputs = [ openssl rustPlatform.cargoSetupHook ]

```suggestion
  buildInputs = [
  	openssl
  	rustPlatform.cargoSetupHook
  ]
```

I might need a rationale why hooks are now buildInputs as opposed to nativeBuildInputs.
