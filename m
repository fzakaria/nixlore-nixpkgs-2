From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: fix building with glib 2.68
Date: Thu, 13 May 2021 16:29:50 +0000
Message-ID: <122183.rc631941046@nixpkgs.nixlore.dev>
In-Reply-To: <122183.patch.81beca93bb80@nixpkgs.nixlore.dev>
References: <122183@nixpkgs.nixlore.dev> <122183.patch.81beca93bb80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122183#discussion_r631941046
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
> @@ -23,6 +23,18 @@ stdenv.mkDerivation rec {
> [...]
>        ++ lib.optionals withX [ gdk-pixbuf-xlib gtk3 gtkmm3 libX11 libXext libXinerama libXi libXrender libXrandr libXtst ];
>  
> +  patches = [
> +    # Fix building with glib 2.68. Remove after next release.
> +    # We drop AUTHORS due to conflicts when applying.
> +    # https://github.com/vmware/open-vm-tools/pull/505
> +    (fetchpatch {
> +    url = "https://github.com/vmware/open-vm-tools/commit/82931a1bcb39d5132910c7fb2ddc086c51d06662.patch";

The formatting of this is a tiny bit off, but otherwise this LGTM.
