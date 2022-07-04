From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Mon, 04 Jul 2022 19:57:27 +0000
Message-ID: <174634.rc913247972@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#discussion_r913247972
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/suil/default.nix b/pkgs/development/libraries/audio/suil/default.nix
> @@ -19,8 +13,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pkg-config wafHook python3 ];
>    buildInputs = [ gtk2 lv2 serd sord sratom ]
> -    ++ (lib.optionals withQt4 [ qt4 ])
> -    ++ (lib.optionals withQt5 (with qt5; [ qtbase qttools ]));
> +    ++ (with qt5; [ qtbase qttools ]);

Most probably `qttools` should be in `nativeBuildInputs`.
