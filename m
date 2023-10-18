From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Wed, 18 Oct 2023 20:32:08 +0000
Message-ID: <228099.rc1364502391@nixpkgs.nixlore.dev>
In-Reply-To: <228099.r1686060349@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.r1686060349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1364502391
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/opentype-sanitizer/default.nix b/pkgs/tools/security/opentype-sanitizer/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, lz4
> +, meson
> +, ninja
> +, pkg-config
> +, woff2
> +}:
> +
> +stdenv.mkDerivation rec {

The modern approach nowadays is:

1. Use `pkgs/by-name/`.
2. Use `stdenv.mkDerivation(finalAttrs: {`...
