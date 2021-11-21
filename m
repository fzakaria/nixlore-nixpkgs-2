From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: 0.226 -> 0.237
Date: Sun, 21 Nov 2021 02:21:22 +0000
Message-ID: <146831.rc753737359@nixpkgs.nixlore.dev>
In-Reply-To: <146831.patch.b8d69b120d8e@nixpkgs.nixlore.dev>
References: <146831@nixpkgs.nixlore.dev> <146831.patch.b8d69b120d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146831#discussion_r753737359
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/mame/default.nix b/pkgs/misc/emulators/mame/default.nix
> @@ -34,17 +47,16 @@ in mkDerivation {
>      "TOOLS=1"
>      "USE_LIBSDL=1"
>    ]
> -  ++ lib.optionals stdenv.cc.isClang [ "CC=clang" "CXX=clang++" ]
> -  ;
> +  ++ lib.optionals stdenv.cc.isClang [ "CC=clang" "CXX=clang++" ];

how about unconditionally providing `CC=${stdenv.cc.targetPrefix}cc CXX=${stdenv.cc.targetPrefix}c++`
