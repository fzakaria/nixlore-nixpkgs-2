From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix build on darwin
Date: Mon, 08 Aug 2022 23:02:03 +0000
Message-ID: <185714.rc940734431@nixpkgs.nixlore.dev>
In-Reply-To: <185714.rc940704696@nixpkgs.nixlore.dev>
References: <185714@nixpkgs.nixlore.dev> <185714.rc940704696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185714#discussion_r940734431
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -93,6 +107,14 @@ stdenv.mkDerivation rec {
> [...]
>      })
> +  ] ++ [
> +    # https://bugs.webkit.org/show_bug.cgi?id=232934
> +    ./fix-build-without-opengl-or-es.patch
> +    # https://bugs.webkit.org/show_bug.cgi?id=126433
> +    ./fix-conflicting-types-on-darwin.patch
> +    # non upstreamed patches
> +    ./fix-wtf-errors-on-darwin.patch

Patch 126433 was actually merged and then reverted.

I'm afraid I don't have time to upstream them these days. I'm welcome if anyone else does it before me.
