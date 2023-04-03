From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: remove poppler_gi variant
Date: Mon, 03 Apr 2023 21:35:13 +0000
Message-ID: <223577.rc1156478237@nixpkgs.nixlore.dev>
In-Reply-To: <223577.patch.4fbffe0a9f09@nixpkgs.nixlore.dev>
References: <223577@nixpkgs.nixlore.dev> <223577.patch.4fbffe0a9f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223577#discussion_r1156478237
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
> @@ -86,7 +90,8 @@ stdenv.mkDerivation (finalAttrs: rec {
>      nss
>    ] ++ lib.optionals (qt5Support || qt6Support) [
>      qtbase
> -  ] ++ lib.optionals introspectionSupport [
> +  ] ++ lib.optionals withIntrospection [
> +    # TODO: REMOVE
>      gobject-introspection
>    ];

And change to only build GLIB in `cmakeFlags` when suffix is glib here.
