From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt-5: add buildPackages.stdenv.cc to nativeBuildInputs
Date: Thu, 09 Mar 2023 12:48:36 +0000
Message-ID: <220310.rc1130981121@nixpkgs.nixlore.dev>
In-Reply-To: <220310.patch.ceb4d990d2b8@nixpkgs.nixlore.dev>
References: <220310@nixpkgs.nixlore.dev> <220310.patch.ceb4d990d2b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220310#discussion_r1130981121
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
> @@ -16,7 +20,9 @@ mkDerivation (args // {
>    inherit pname version src;
>    patches = (args.patches or []) ++ (patches.${pname} or []);
>  
> -  nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ perl self.qmake ];
> +  nativeBuildInputs = (args.nativeBuildInputs or [])
> +                      ++ [ buildPackages.perl self.qmake ]
> +                      ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.stdenv.cc ];

Same bracket problem here. Won't eval as it is.
