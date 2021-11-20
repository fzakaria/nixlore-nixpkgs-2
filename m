From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: use lib.getDev to allow building with boringssl
Date: Sat, 20 Nov 2021 01:00:11 +0000
Message-ID: <146646.rc753610953@nixpkgs.nixlore.dev>
In-Reply-To: <146646.rc753596171@nixpkgs.nixlore.dev>
References: <146646@nixpkgs.nixlore.dev> <146646.rc753596171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146646#discussion_r753610953
X-GitHub-Login: SuperSandro2000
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

I think every package must have an out output even if it is empty or things break very deep.
