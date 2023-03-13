From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: 17.04 -> 17.05
Date: Mon, 13 Mar 2023 12:18:33 +0000
Message-ID: <217846.rc1133845515@nixpkgs.nixlore.dev>
In-Reply-To: <217846.rc1131667455@nixpkgs.nixlore.dev>
References: <217846@nixpkgs.nixlore.dev> <217846.rc1131667455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217846#discussion_r1133845515
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
> @@ -22,40 +22,33 @@ stdenv.mkDerivation rec {
> [...]
> +    "DEST_BIN=${placeholder "out"}/bin"
> +    "DEST_SHARE=${placeholder "lib"}/lib/p7zip"
> +    "DEST_MAN=${placeholder "man"}/share/man"
> +    "DEST_SHARE_DOC=${placeholder "doc"}/share/doc/p7zip"
> +  ];
>  
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=c++11-narrowing";
> +  outputs = [ "out" "lib" "doc" "man" ];

> This is nothing but a personal preference but [growing stronger](https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887).

With the link only having yourself mention outputs.

Respectfully I'd like to keep it here near where install related stuff tends to go
