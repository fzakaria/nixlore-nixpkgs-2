From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_15: fix build!=(host==target) cross compilation
Date: Mon, 17 Apr 2023 06:08:38 +0000
Message-ID: <226551.rc1168216678@nixpkgs.nixlore.dev>
In-Reply-To: <226551.patch.77c704adf2cc@nixpkgs.nixlore.dev>
References: <226551@nixpkgs.nixlore.dev> <226551.patch.77c704adf2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226551#discussion_r1168216678
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/clang/default.nix b/pkgs/development/compilers/llvm/15/clang/default.nix
> @@ -36,9 +36,11 @@ let
>        "-DSPHINX_OUTPUT_MAN=ON"
>        "-DSPHINX_OUTPUT_HTML=OFF"
>        "-DSPHINX_WARNINGS_AS_ERRORS=OFF"
> -    ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +    ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [

nice catch!
