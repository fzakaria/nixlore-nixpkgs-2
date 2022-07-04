From: "alexreinking" <alexreinking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: 10.0.0 -> 14.0.0
Date: Mon, 04 Jul 2022 16:42:39 +0000
Message-ID: <180015.rc913145481@nixpkgs.nixlore.dev>
In-Reply-To: <180015.patch.e53425ac5193@nixpkgs.nixlore.dev>
References: <180015@nixpkgs.nixlore.dev> <180015.patch.e53425ac5193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180015#discussion_r913145481
X-GitHub-Login: alexreinking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -60,6 +58,6 @@ llvmPackages.stdenv.mkDerivation rec {
>      homepage = "https://halide-lang.org";
>      license = licenses.mit;
>      platforms = platforms.all;
> -    maintainers = [ maintainers.ck3d ];
> +    maintainers = with maintainers; [ ck3d atila ];

GitHub won't let me comment on unchanged lines, but `libpng` and `libjpeg` are optional dependencies (libHalide does not link to them) and `eigen` and `openblas` are required only for particular example applications, which I don't think are (or should be) built here, so those can definitely be removed.
