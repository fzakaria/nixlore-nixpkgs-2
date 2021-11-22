From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: use lib.getDev to allow building with boringssl
Date: Mon, 22 Nov 2021 19:46:04 +0000
Message-ID: <146646.rc754585967@nixpkgs.nixlore.dev>
In-Reply-To: <146646.rc753596171@nixpkgs.nixlore.dev>
References: <146646@nixpkgs.nixlore.dev> <146646.rc753596171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146646#discussion_r754585967
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -126,7 +126,7 @@ stdenv.mkDerivation rec {
>      # Install completions
>      make -C scripts install
>    '' + lib.optionalString scpSupport ''
> -    sed '/^dependency_libs/s|${libssh2.dev}|${libssh2.out}|' -i "$out"/lib/*.la
> +    sed '/^dependency_libs/s|${lib.getDev libssh2}|${lib.getOutput "out" libssh2}|' -i "$out"/lib/*.la

Well, it looks like you want the output that contains the libraries, so `lib.getLib` is most accurate.

> merge rights

:heavy_check_mark:
