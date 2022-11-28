From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: init at 3.12.0a2
Date: Mon, 28 Nov 2022 23:58:22 +0000
Message-ID: <203468.rc1034169216@nixpkgs.nixlore.dev>
In-Reply-To: <203468.rc1034146085@nixpkgs.nixlore.dev>
References: <203468@nixpkgs.nixlore.dev> <203468.rc1034146085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203468#discussion_r1034169216
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -333,14 +333,11 @@ in with passthru; stdenv.mkDerivation {
>      # Never even try to use lchmod on linux,
>      # don't rely on detecting glibc-isms.
>      "ac_cv_func_lchmod=no"
> -  ] ++ optionals (libxcrypt != null) [
> -    "CFLAGS=-I${libxcrypt}/include"
> -    "LIBS=-L${libxcrypt}/lib"

Passed libxcrypt via buildInputs, because it wouldn't be found. So very intentional,
