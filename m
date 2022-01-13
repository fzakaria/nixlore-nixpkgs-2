From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.3.3 -> 21.3.4
Date: Thu, 13 Jan 2022 19:44:02 +0000
Message-ID: <154926.rc784273199@nixpkgs.nixlore.dev>
In-Reply-To: <154926.patch.c1a712267026@nixpkgs.nixlore.dev>
References: <154926@nixpkgs.nixlore.dev> <154926.patch.c1a712267026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154926#discussion_r784273199
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -47,18 +47,20 @@ self = stdenv.mkDerivation {
> [...]
>    #  ~35 MB in $drivers; watch https://launchpad.net/ubuntu/+source/mesa/+changelog
>    patches = [
> -    # fixes pkgsMusl.mesa build
> +    # To fix flickering on Intel GPUs (iris), see https://github.com/NixOS/nixpkgs/issues/153377:
>      (fetchpatch {
> -      url = "https://raw.githubusercontent.com/void-linux/void-packages/b9f58f303ae23754c95d5d1fe87a98b5a2d8f271/srcpkgs/mesa/patches/musl.patch";
> -      sha256 = "sha256-Jyl7ILLhn8hBJG7afnEjE8H56Wz/1bxkvlqfrXK5U7I=";
> +      url = "https://gitlab.freedesktop.org/mesa/mesa/-/commit/07dc3d4238e57901ccf98e0b506d9aad2c86b9d9.diff";

Hopefully https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/14505 will be merged soon so we can ensure that this patch remains available under a fixed URL.
