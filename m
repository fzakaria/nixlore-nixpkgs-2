From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix build on darwin
Date: Wed, 10 Aug 2022 00:17:32 +0000
Message-ID: <185714.rc941903904@nixpkgs.nixlore.dev>
In-Reply-To: <185714.rc941224873@nixpkgs.nixlore.dev>
References: <185714@nixpkgs.nixlore.dev> <185714.rc941224873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185714#discussion_r941903904
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -93,6 +108,17 @@ stdenv.mkDerivation rec {
> [...]
> +  ] ++ [
> +    # https://bugs.webkit.org/show_bug.cgi?id=232934
> +    (fetchpatch {
> +      url = "https://git.yoctoproject.org/poky/plain/meta/recipes-sato/webkit/webkitgtk/0001-Fix-build-without-opengl-or-es.patch";
> +      sha256 = "sha256-9MUDNTda2yxo5knhBKu2PQXNASgTW2Z7H4F0aFt4b0Q=";
> +    })
> +    # https://bugs.webkit.org/show_bug.cgi?id=126433
> +    ./fix-conflicting-types-on-darwin.patch

Done, with an additional postFetch that changes `#ifdef __APPLE__` to `#if defined(__APPLE__)`.
