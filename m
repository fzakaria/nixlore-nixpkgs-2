From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: fix cross compilation
Date: Sat, 18 Dec 2021 17:39:12 +0000
Message-ID: <151184.rc771848032@nixpkgs.nixlore.dev>
In-Reply-To: <151184.patch.9765e471b15b@nixpkgs.nixlore.dev>
References: <151184@nixpkgs.nixlore.dev> <151184.patch.9765e471b15b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151184#discussion_r771848032
X-GitHub-Login: roberth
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

Would it make sense for `rustc` to set this through a hook? The `zcash` package does the same.

cc rustc maintainers @madjar @cstrahan @globin @havvy
