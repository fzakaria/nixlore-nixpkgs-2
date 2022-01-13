From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.3.3 -> 21.3.4
Date: Thu, 13 Jan 2022 20:02:30 +0000
Message-ID: <154926.rc784284948@nixpkgs.nixlore.dev>
In-Reply-To: <154926.patch.c1a712267026@nixpkgs.nixlore.dev>
References: <154926@nixpkgs.nixlore.dev> <154926.patch.c1a712267026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154926#discussion_r784284948
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -47,18 +47,20 @@ self = stdenv.mkDerivation {
> [...]
>      (fetchpatch {
> -      url = "https://raw.githubusercontent.com/void-linux/void-packages/b9f58f303ae23754c95d5d1fe87a98b5a2d8f271/srcpkgs/mesa/patches/musl.patch";
> -      sha256 = "sha256-Jyl7ILLhn8hBJG7afnEjE8H56Wz/1bxkvlqfrXK5U7I=";
> +      url = "https://gitlab.freedesktop.org/mesa/mesa/-/commit/07dc3d4238e57901ccf98e0b506d9aad2c86b9d9.diff";
> +      sha256 = "sha256-3fa1qHJes3x1/iXsxfjgy9HnEGlOyFtJatSkU1a3XDI=";
>      })
> +    # fixes pkgsMusl.mesa build
> +    ./musl.patch

Not ideal but Void Linux is still at 21.3.3 (https://github.com/void-linux/void-packages/blob/4384718b0361de66efda66444a1526e140f88725/srcpkgs/mesa/template) and there doesn't seem to be a PR yet.
