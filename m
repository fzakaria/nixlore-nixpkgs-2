From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: fix cross compilation
Date: Sat, 19 Feb 2022 04:42:19 +0000
Message-ID: <151184.rc810446175@nixpkgs.nixlore.dev>
In-Reply-To: <151184.rc771848032@nixpkgs.nixlore.dev>
References: <151184@nixpkgs.nixlore.dev> <151184.rc771848032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151184#discussion_r810446175
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -78,7 +79,8 @@ stdenv.mkDerivation rec {
>  
>      "--enable-installed-tests"
>      "--enable-always-build-tests"
> -  ] ++ lib.optional stdenv.isDarwin "--disable-Bsymbolic";
> +  ] ++ lib.optional stdenv.isDarwin "--disable-Bsymbolic"
> +    ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "RUST_TARGET=${rust.toRustTarget stdenv.hostPlatform}";

https://gitlab.gnome.org/search?project_id=296&search=RUST_TARGET
