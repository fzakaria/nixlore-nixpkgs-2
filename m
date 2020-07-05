From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: 3.52.1 -> 3.54
Date: Sun, 05 Jul 2020 18:27:41 +0000
Message-ID: <91746.rc449905400@nixpkgs.nixlore.dev>
In-Reply-To: <91746.rc449898866@nixpkgs.nixlore.dev>
References: <91746@nixpkgs.nixlore.dev> <91746.rc449898866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91746#discussion_r449905400
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
> @@ -52,43 +58,33 @@ in stdenv.mkDerivation rec {
> [...]
> +      --target ${target} \
> +      -Dhost_arch=${host} \
> +      -Duse_system_zlib=1 \
> +      ${stdenv.lib.optionalString stdenv.isDarwin "--clang"} \
> +      ${stdenv.lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) "--disable-tests"}
> +  '';
> +
> +  NIX_CFLAGS_COMPILE = "-Wno-error -DNIX_NSS_LIBDIR=\"$(out)/lib/\"";

Right, yes. The reason why I put this there is that the patch introduced by @aszlig in 2012 patches a Makefile to set this and later uses it in code. I'm honestly not sure why it is there or how to test it. The commit talks about "built-in CA root certificates", which I can't seem to find in any of the nss outputs.
Edit: apparently they're part of some library. Still not sure how to test it, though. How do certificate stores work -.-
Edit2: running strings on these libraries, it probably does end out just putting $out in there, so that's definitely wrong.
