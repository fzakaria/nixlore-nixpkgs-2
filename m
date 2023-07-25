From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngtcp2: 0.15.0 -> 0.17.0
Date: Tue, 25 Jul 2023 14:37:59 +0000
Message-ID: <236613.rc1273650481@nixpkgs.nixlore.dev>
In-Reply-To: <236613.rc1273630921@nixpkgs.nixlore.dev>
References: <236613@nixpkgs.nixlore.dev> <236613.rc1273630921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236613#discussion_r1273650481
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ngtcp2/default.nix b/pkgs/development/libraries/ngtcp2/default.nix
> @@ -27,6 +27,11 @@ stdenv.mkDerivation rec {
>      "-DENABLE_STATIC_LIB=OFF"
>    ];
>  
> +  preConfigure = lib.optionalString (!stdenv.isDarwin) ''

Oops, wasn't paying attention. This condition is not necessary, I'll fix it.
