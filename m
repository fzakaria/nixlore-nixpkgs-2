From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] binutils: symlink libraries and headers for "target" to lib/ and include/
Date: Tue, 31 Jan 2023 10:15:52 +0000
Message-ID: <213662.rc1091718412@nixpkgs.nixlore.dev>
In-Reply-To: <213662.patch.b73942bc8e5b@nixpkgs.nixlore.dev>
References: <213662@nixpkgs.nixlore.dev> <213662.patch.b73942bc8e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213662#discussion_r1091718412
X-GitHub-Login: alyssais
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

I think you could inline the globs here and avoid the loop and many `ln`s (unless there's a huge number of headers).
