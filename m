From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_libgudev:_237_=E2=86=92_238?=
Date: Thu, 06 Jul 2023 14:43:31 +0000
Message-ID: <241939.rc1254546060@nixpkgs.nixlore.dev>
In-Reply-To: <241939.patch.d9a4482cd8a4@nixpkgs.nixlore.dev>
References: <241939@nixpkgs.nixlore.dev> <241939.patch.d9a4482cd8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241939#discussion_r1254546060
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/umockdev/default.nix b/pkgs/development/libraries/umockdev/default.nix
> @@ -81,12 +84,25 @@ stdenv.mkDerivation rec {
>      ln -s "$PWD/libumockdev-preload.so.0" "$out/lib/libumockdev-preload.so.0"
>    '';
>  
> +  passthru = {
> +    # libgudev is needed for an optional test but it itself relies on umockdev for testing.

Hooh, interesting bootstrapping problem :-D But LGTM :+1:
