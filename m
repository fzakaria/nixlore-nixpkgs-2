From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Sun, 09 Jul 2023 11:28:34 +0000
Message-ID: <217428.rc1257464632@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1257464632
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -172,7 +174,7 @@ let
>        mkdir -p $bin
>        mv $out/bin $bin/bin
>  
> -    '' + lib.optionalString (!stdenv.hostPlatform.isWindows)
> +    '' + lib.optionalString (makeWrapper != null)

`lib.meta.availableOn makeWrapper stdenv.hostPlatform` would be a possibility or querying `meta.broken` of `makeWrapper`—or just expanding the conditional.

For better or worse, the convention in nixpkgs is that the expression using a package decides whether it can use it or not. This also has the sense that it prevents stuff from being silently unavailable which can alter configure time settings etc.
