From: "RasmusRendal" <RasmusRendal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxHash: Build with cmake and allow all platforms
Date: Wed, 11 May 2022 10:45:51 +0000
Message-ID: <163279.rc870151487@nixpkgs.nixlore.dev>
In-Reply-To: <163279.rc870149586@nixpkgs.nixlore.dev>
References: <163279@nixpkgs.nixlore.dev> <163279.rc870149586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163279#discussion_r870151487
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xxHash/default.nix b/pkgs/development/libraries/xxHash/default.nix
> @@ -11,21 +17,25 @@ stdenv.mkDerivation rec {
> [...]
> -  # pkgs/build-support/setup-hooks/compress-man-pages.sh hook fails
> -  # to compress symlinked manpages. Avoid compressing manpages until
> -  # it's fixed.
> -  dontGzipMan = true;
> +  cmakeDir = "../cmake_unofficial";
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=${if buildSharedLibs then "ON" else "OFF"}"

Don't we want to keep the option though? A lot of nix packages does seem to have this pattern (although `buildSharedLibs` should probably be renamed to `enableStatic`).

EDIT: Did the rename now, while squashing your other comment.
