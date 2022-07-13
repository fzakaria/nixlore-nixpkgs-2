From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: Fix build for aarch64-darwin
Date: Wed, 13 Jul 2022 10:33:20 +0000
Message-ID: <180327.rc919923759@nixpkgs.nixlore.dev>
In-Reply-To: <180327.rc919875852@nixpkgs.nixlore.dev>
References: <180327@nixpkgs.nixlore.dev> <180327.rc919875852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180327#discussion_r919923759
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -53,6 +53,8 @@ let
>        ./qtbase.patch.d/0009-qtbase-qtpluginpath.patch
>        ./qtbase.patch.d/0010-qtbase-assert.patch
>        ./qtbase.patch.d/0011-fix-header_module.patch
> +    ] ++ lib.optional (stdenv.isDarwin && stdenv.isAarch64) [
> +      ./qtbase.patch.d/0002-qtbase-mac-arm64.patch

Homebrew took the universal way:

https://raw.githubusercontent.com/Homebrew/formula-patches/9dc732/qt/qt-split-arch.patch

i.e. copy the whole folder to macx-clang-x64 and macx-clang-arm64.
