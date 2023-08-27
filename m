From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: enable windows cross-compilation, make win-dll-hook link to distant dependancies
Date: Sun, 27 Aug 2023 17:58:12 +0000
Message-ID: <227818.rc1306701327@nixpkgs.nixlore.dev>
In-Reply-To: <227818@nixpkgs.nixlore.dev>
References: <227818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227818#discussion_r1306701327
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
>      xz
>      xz.bin
>    ];
> -  buildInputs = [ bash ]
> +  buildInputs = lib.optionals (!stdenv.hostPlatform.isWindows) [ bash ]

can be dropped https://github.com/NixOS/nixpkgs/commit/7bc650eccac8ee2d032a5beee6d44ff18527f7b6
