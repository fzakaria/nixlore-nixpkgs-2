From: "devholic" <devholic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter: add darwin support
Date: Wed, 05 Jul 2023 11:50:09 +0000
Message-ID: <210067.rc1252992965@nixpkgs.nixlore.dev>
In-Reply-To: <210067.rc1252964613@nixpkgs.nixlore.dev>
References: <210067@nixpkgs.nixlore.dev> <210067.rc1252964613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210067#discussion_r1252992965
X-GitHub-Login: devholic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -18,6 +20,8 @@ let
>        outputs = [ "out" "cache" ];
>  
>        buildInputs = [ git ];
> +      nativeBuildInputs = [ unzip ]
> +        ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];

There are mac specific dependencies in Flutter SDK (e.g. `sw_ver`), so I put DarwinTools to the nativeBuildInputs.
