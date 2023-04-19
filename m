From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: widen cross support using emulation
Date: Wed, 19 Apr 2023 01:09:47 +0000
Message-ID: <226922.rc1170706233@nixpkgs.nixlore.dev>
In-Reply-To: <226922.rc1170665330@nixpkgs.nixlore.dev>
References: <226922@nixpkgs.nixlore.dev> <226922.rc1170665330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226922#discussion_r1170706233
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqmi/default.nix b/pkgs/development/libraries/libqmi/default.nix
> @@ -42,35 +43,45 @@ stdenv.mkDerivation rec {
> [...]
> -    (lib.mesonBool "gtk_doc" (stdenv.buildPlatform == stdenv.hostPlatform))
> -    (lib.mesonBool "introspection" (stdenv.buildPlatform == stdenv.hostPlatform))
> -    (lib.mesonBool "man" (stdenv.buildPlatform == stdenv.hostPlatform))
> +    (lib.mesonBool "gtk_doc" withIntrospection)
> +    (lib.mesonBool "introspection" withIntrospection)
> +    (lib.mesonBool "man" withMan)
> +    (lib.mesonBool "qrtr" withIntrospection)
> +    (lib.mesonBool "udev" withIntrospection)

They are introspection-based libraries, so they won't build for cross setups where we can't do introspection, e.g. s390-linux.
