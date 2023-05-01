From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks: append RT_DIR arg in wrapper
Date: Mon, 01 May 2023 14:21:51 +0000
Message-ID: <229298.rc1181607341@nixpkgs.nixlore.dev>
In-Reply-To: <229298.patch.15f758a6b51e@nixpkgs.nixlore.dev>
References: <229298@nixpkgs.nixlore.dev> <229298.patch.15f758a6b51e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229298#discussion_r1181607341
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
> @@ -71,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
>      for i in "$out"/bin/*; do
>          test -L "$i" || {
>              wrapProgram "$i" \
> +              --append-flags "RT_DIR=${glibc}" \

TODO: This will probably not work on darwin.
