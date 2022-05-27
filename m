From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: 12.0.0 -> 12.0.5
Date: Fri, 27 May 2022 17:23:36 +0000
Message-ID: <174744.rc883805381@nixpkgs.nixlore.dev>
In-Reply-To: <174744.patch.8daaf8e398f3@nixpkgs.nixlore.dev>
References: <174744@nixpkgs.nixlore.dev> <174744.patch.8daaf8e398f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174744#discussion_r883805381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
> @@ -25,21 +25,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ fuse3 glib icu libdnet libdrm libmspack libtirpc openssl pam procps rpcsvc-proto udev xercesc ]
>        ++ lib.optionals withX [ gdk-pixbuf-xlib gtk3 gtkmm3 libX11 libXext libXinerama libXi libXrender libXrandr libXtst ];
>  
> -  patches = [
> -    # glibc 2.35 and GCC 11 & 12 reporting possible array bounds overflow
> -    # Will be fixed in the release after 12.0.0
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
