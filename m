From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oculante: fix wayland
Date: Wed, 03 May 2023 03:51:54 +0000
Message-ID: <229532.rc1183216386@nixpkgs.nixlore.dev>
In-Reply-To: <229532.rc1183109583@nixpkgs.nixlore.dev>
References: <229532@nixpkgs.nixlore.dev> <229532.rc1183109583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229532#discussion_r1183216386
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/oculante/default.nix b/pkgs/applications/graphics/oculante/default.nix
> @@ -44,19 +46,23 @@ rustPlatform.buildRustPackage rec {
>    buildInputs = [
>      openssl
>      fontconfig
> -  ] ++ lib.optionals stdenv.isLinux [
> +   ] ++ lib.optionals stdenv.isLinux [
> +    libGL
> +    libX11

I'm scared to even say, maybe this time?
