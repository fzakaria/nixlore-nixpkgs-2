From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: Handle post-merge reviews
Date: Sat, 03 Sep 2022 12:41:43 +0000
Message-ID: <189562.rc962149480@nixpkgs.nixlore.dev>
In-Reply-To: <189562.rc962131135@nixpkgs.nixlore.dev>
References: <189562@nixpkgs.nixlore.dev> <189562.rc962131135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189562#discussion_r962149480
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -37,39 +34,28 @@ stdenv.mkDerivation rec {
> [...]
> +    gobject-introspection
>      desktop-file-utils
>      blueprint-compiler
>      ninja
> -    # For post-install.py
> -    python3
> -    gtk3-x11 # For gtk-update-icon-cache
> -    glib # For glib-compile-schemas

Yeah it should be in both. It would stop working once we enable `strictDeps`.
