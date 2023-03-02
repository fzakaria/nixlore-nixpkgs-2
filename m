From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: (re-)disable introspection if no emulator
Date: Thu, 02 Mar 2023 13:59:18 +0000
Message-ID: <219155.rc1123140911@nixpkgs.nixlore.dev>
In-Reply-To: <219155.rc1123079717@nixpkgs.nixlore.dev>
References: <219155@nixpkgs.nixlore.dev> <219155.rc1123079717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219155#discussion_r1123140911
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-core/default.nix b/pkgs/development/libraries/at-spi2-core/default.nix
> @@ -30,11 +32,13 @@ stdenv.mkDerivation rec {
> [...]
>      meson
>      ninja
>      pkg-config
> -    gobject-introspection
>      makeWrapper
> +  ] ++ lib.optionals withIntrospection [
> +    gobject-introspection
>    ];

at-spi2-core will only enable introspection if it detects gobject-introspection, and the "introspection" option is not set to no (default is auto).  So we should probably just drop the `-Dintrospection=yes`.  I'll do that.
