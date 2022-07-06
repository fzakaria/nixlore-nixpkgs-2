From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucenepp: fix libdir for pkgconfig
Date: Wed, 06 Jul 2022 09:08:02 +0000
Message-ID: <173015.rc914603612@nixpkgs.nixlore.dev>
In-Reply-To: <173015.patch.acf97a1d046d@nixpkgs.nixlore.dev>
References: <173015@nixpkgs.nixlore.dev> <173015.patch.acf97a1d046d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173015#discussion_r914603612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lucene++/default.nix b/pkgs/development/libraries/lucene++/default.nix
> @@ -17,6 +17,14 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    substituteInPlace src/config/core/liblucene++.pc.in \
> +      --replace "libdir=@LIB_DESTINATION@" "libdir=\''${prefix}/lib" \
> +      --replace "-L@LIB_DESTINATION@" "-L\''${libdir}"
> +
> +    substituteInPlace src/config/contrib/liblucene++-contrib.pc.in \
> +      --replace "libdir=@LIB_DESTINATION@" "libdir=\''${prefix}/lib" \
> +      --replace "-L@LIB_DESTINATION@" "-L\''${libdir}"

Is this fixed upstream and we could fetch a commit?
