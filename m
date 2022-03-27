From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgpod: reduce propagated libraries, cleanup
Date: Sun, 27 Mar 2022 14:14:58 +0000
Message-ID: <165949.rc835913974@nixpkgs.nixlore.dev>
In-Reply-To: <165949.patch.073206c8e017@nixpkgs.nixlore.dev>
References: <165949@nixpkgs.nixlore.dev> <165949.patch.073206c8e017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165949#discussion_r835913974
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpod/default.nix b/pkgs/development/libraries/libgpod/default.nix
> @@ -27,20 +40,30 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://sourceforge.net/projects/gtkpod/";
>      description = "Library used by gtkpod to access the contents of an ipod";
> -    license = "LGPL";
> -    platforms = lib.platforms.gnu ++ lib.platforms.linux;
> +    license = licenses.lgpl2;

It appears to be `lgpl21Plus`: https://sourceforge.net/p/gtkpod/libgpod/ci/master/tree/src/itdb_sqlite.c
