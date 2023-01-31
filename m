From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] binutils: symlink libraries and headers for "target" to lib/ and include/
Date: Tue, 31 Jan 2023 14:12:58 +0000
Message-ID: <213662.rc1091987650@nixpkgs.nixlore.dev>
In-Reply-To: <213662.rc1091718412@nixpkgs.nixlore.dev>
References: <213662@nixpkgs.nixlore.dev> <213662.rc1091718412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213662#discussion_r1091987650
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -228,6 +228,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # TODO(trofi): fix installation paths upstream so we could remove this
> +  # code and have "lib" output unconditionally.
> +  postInstall = lib.optionalString (hostPlatform != targetPlatform) ''
> +    for e in $out/${hostPlatform.config}/${targetPlatform.config}/lib/*; do
> +      ln -vs $e $out/lib/
> +    done
> +    for e in $out/${hostPlatform.config}/${targetPlatform.config}/include/*; do
> +      ln -vs $e $dev/include/

Ah, good point! Yeah, it's just 7 files. Will do in a few hours.
