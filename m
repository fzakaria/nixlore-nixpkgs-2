From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qvge: enable on darwin
Date: Sat, 20 Nov 2021 19:33:34 +0000
Message-ID: <146786.rc753706633@nixpkgs.nixlore.dev>
In-Reply-To: <146786.patch.fedc3db7ba5a@nixpkgs.nixlore.dev>
References: <146786@nixpkgs.nixlore.dev> <146786.patch.fedc3db7ba5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146786#discussion_r753706633
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qvge/default.nix b/pkgs/applications/graphics/qvge/default.nix
> @@ -25,15 +27,15 @@ mkDerivation rec {
>      inherit graphviz;
>    });
>  
> -  nativeBuildInputs = [ qmake ];
> +  nativeBuildInputs = [ wrapQtAppsHook qmake ];
>  
> -  buildInputs = [ qtx11extras ];
> +  buildInputs = [ qtx11extras ] ++ lib.optional stdenv.isDarwin qtsvg;

Is `qtx11extras` really required on darwin?
