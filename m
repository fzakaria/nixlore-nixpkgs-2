From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk3: restore x11 support on darwin
Date: Mon, 01 Nov 2021 15:16:20 +0000
Message-ID: <132239.rc740293130@nixpkgs.nixlore.dev>
In-Reply-To: <132239.patch.84f58338db38@nixpkgs.nixlore.dev>
References: <132239@nixpkgs.nixlore.dev> <132239.patch.84f58338db38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132239#discussion_r740293130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -159,6 +161,9 @@ stdenv.mkDerivation rec {
>    NIX_CFLAGS_COMPILE = "-DG_ENABLE_DEBUG -DG_DISABLE_CAST_CHECKS";
>  
>    postPatch = ''
> +    # See https://github.com/NixOS/nixpkgs/issues/132259
> +    sed -i "0,/x11_enabled = false/s///" meson.build

Can we use substituteInPlace to at least log a warning when this fails?
