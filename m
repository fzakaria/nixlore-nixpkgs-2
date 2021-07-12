From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-vm-tools: 11.2.5 -> 11.3.0
Date: Mon, 12 Jul 2021 01:20:48 +0000
Message-ID: <129978.rc667568952@nixpkgs.nixlore.dev>
In-Reply-To: <129978.patch.c619e1187952@nixpkgs.nixlore.dev>
References: <129978@nixpkgs.nixlore.dev> <129978.patch.c619e1187952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129978#discussion_r667568952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
> @@ -1,51 +1,35 @@
> [...]
> +  buildInputs = [ fuse glib icu libdnet libdrm libmspack libtirpc openssl pam procps rpcsvc-proto udev xercesc ]
>        ++ lib.optionals withX [ gdk-pixbuf-xlib gtk3 gtkmm3 libX11 libXext libXinerama libXi libXrender libXrandr libXtst ];
>  
> -  patches = [
> -    # Fix building with glib 2.68. Remove after next release.
> -    # We drop AUTHORS due to conflicts when applying.
> -    # https://github.com/vmware/open-vm-tools/pull/505
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
