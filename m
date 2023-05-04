From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doxygen: enable sqlite3 output
Date: Thu, 04 May 2023 16:58:35 +0000
Message-ID: <227485.rc1185278700@nixpkgs.nixlore.dev>
In-Reply-To: <227485.rc1185262849@nixpkgs.nixlore.dev>
References: <227485@nixpkgs.nixlore.dev> <227485.rc1185262849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227485#discussion_r1185278700
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
> @@ -19,16 +30,24 @@ stdenv.mkDerivation rec {
> [...]
> +    ++ lib.optionals withSqlite [ sqlite.dev ]
>      ++ lib.optionals (qt5 != null) (with qt5; [ qtbase wrapQtAppsHook ])
>      ++ lib.optionals stdenv.isDarwin [ CoreServices ];
>  
>    cmakeFlags =
> -    [ "-DICONV_INCLUDE_DIR=${libiconv}/include" ] ++
> -    lib.optional (qt5 != null) "-Dbuild_wizard=YES";
> +    [ "-DICONV_INCLUDE_DIR=${libiconv}/include" ]

Why?

Edit: sorry, was on the phone and didn't get that you just meant to pull it up onto the same line.
