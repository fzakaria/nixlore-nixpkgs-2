From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ImageMagick: Silence flood of deprecation warnings from GCC
Date: Thu, 13 Oct 2022 03:14:38 +0000
Message-ID: <195757.rc994072331@nixpkgs.nixlore.dev>
In-Reply-To: <195757.patch.c85622cec1c0@nixpkgs.nixlore.dev>
References: <195757@nixpkgs.nixlore.dev> <195757.patch.c85622cec1c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195757#discussion_r994072331
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/0001-Silence-flood-of-deprecation-warnings.patch b/pkgs/applications/graphics/ImageMagick/0001-Silence-flood-of-deprecation-warnings.patch
> @@ -0,0 +1,28 @@
> [...]
> +index c8ca87bea..ee42666bf 100755
> +--- a/configure
> ++++ b/configure
> +@@ -9336,6 +9336,7 @@ fi
> + for flag_prefix in $flag_prefixes; do
> +   for arch in $ax_gcc_arch; do
> +     flag="$flag_prefix$arch"
> ++    if test "x$flag" = "x-mtune=x86-64"; then flag="-mtune=generic"; fi # deprecated

Should this patch be sent to upstream developers?
