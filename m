From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Sun, 28 May 2023 22:20:13 +0000
Message-ID: <212795.rc1208673549@nixpkgs.nixlore.dev>
In-Reply-To: <212795.rc1202871995@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.rc1202871995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1208673549
X-GitHub-Login: ghost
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

Agreed.

@Cynerd, for `rustPlatform.cargoSetupHook` you can probably harvest the explanation from this comment: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1169379568
