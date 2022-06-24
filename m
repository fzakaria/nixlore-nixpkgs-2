From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkwave: support darwin build
Date: Fri, 24 Jun 2022 01:16:22 +0000
Message-ID: <178552.rc905628321@nixpkgs.nixlore.dev>
In-Reply-To: <178552.rc905410337@nixpkgs.nixlore.dev>
References: <178552@nixpkgs.nixlore.dev> <178552.rc905410337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178552#discussion_r905628321
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/gtkwave/default.nix b/pkgs/applications/science/electronics/gtkwave/default.nix
> @@ -23,7 +24,13 @@ stdenv.mkDerivation rec {
> [...]
>  
>    nativeBuildInputs = [ pkg-config wrapGAppsHook ];
> -  buildInputs = [ bzip2 glib gperf gtk3 judy tcl tk xz ];
> +  buildInputs = [ bzip2 glib gperf gtk3 judy tcl tk xz ]
> +    ++ lib.optional stdenv.isDarwin gtk-mac-integration;
> +
> +  patches = [ ] ++ lib.optional stdenv.isDarwin [
> +    ./0001-Fix-detection-of-quartz-in-gdk-3.0-target.patch

The pr commit is based on the master branch, but it cannot be applied to the release tarball.
