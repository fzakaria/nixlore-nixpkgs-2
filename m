From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: fix cross compilation
Date: Wed, 07 Sep 2022 20:51:28 +0000
Message-ID: <190174.rc965286496@nixpkgs.nixlore.dev>
In-Reply-To: <190174.patch.c366a94f1e21@nixpkgs.nixlore.dev>
References: <190174@nixpkgs.nixlore.dev> <190174.patch.c366a94f1e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190174#discussion_r965286496
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -61,6 +63,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      fribidi
> +    gobject-introspection

I am still unconvinced gobject-introspection should ever go to `buildInputs` for libraries. I think here, we should rather remove this line https://gitlab.gnome.org/GNOME/vte/-/blob/fb604fe287abf64645a83ef27e2c05da14fbbae0/bindings/gir/meson.build#L17 since meson will already check for GIR.
