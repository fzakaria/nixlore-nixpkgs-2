From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make gdk-pixbuf support avif
Date: Mon, 02 Nov 2020 14:53:53 +0000
Message-ID: <102189.rc516026170@nixpkgs.nixlore.dev>
In-Reply-To: <102189.patch.1cb61c654a74@nixpkgs.nixlore.dev>
References: <102189@nixpkgs.nixlore.dev> <102189.patch.1cb61c654a74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102189#discussion_r516026170
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libavif/default.nix b/pkgs/development/libraries/libavif/default.nix
> @@ -22,11 +23,14 @@ stdenv.mkDerivation rec {
>  
>    # reco: encode libaom slowest but best, decode dav1d fastest
>  
> +  PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_MODULEDIR = "${placeholder "gdkPixbufLoader"}/${gdk-pixbuf.moduleDir}";

Environment variables typically go down, but this expression is already a bit lopsided.
