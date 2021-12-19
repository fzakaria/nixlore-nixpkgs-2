From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: fix cross compilation
Date: Sun, 19 Dec 2021 01:42:25 +0000
Message-ID: <151184.rc771884776@nixpkgs.nixlore.dev>
In-Reply-To: <151184.rc771848032@nixpkgs.nixlore.dev>
References: <151184@nixpkgs.nixlore.dev> <151184.rc771848032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151184#discussion_r771884776
X-GitHub-Login: NickCao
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

`RUST_TARGET` does not seem to be a standard envvar per https://doc.rust-lang.org/cargo/reference/environment-variables.html, most likely to be specific to these packages.
