From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: fix building with glib 2.68
Date: Thu, 13 May 2021 16:22:12 +0000
Message-ID: <122183.rc631935968@nixpkgs.nixlore.dev>
In-Reply-To: <122183.rc631931942@nixpkgs.nixlore.dev>
References: <122183@nixpkgs.nixlore.dev> <122183.rc631931942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122183#discussion_r631935968
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
> @@ -23,6 +23,13 @@ stdenv.mkDerivation rec {
>    buildInputs = [ fuse glib icu libdnet libmspack libtirpc openssl pam procps rpcsvc-proto xercesc ]
>        ++ lib.optionals withX [ gdk-pixbuf-xlib gtk3 gtkmm3 libX11 libXext libXinerama libXi libXrender libXrandr libXtst ];
>  
> +  patches = [
> +    # Fix building with glib 2.68. Remove after next release.
> +    # The patch drops AUTHORS changes due to conflicts, and is further altered for sourceRoot
> +    # https://github.com/vmware/open-vm-tools/pull/505
> +    ./glib-2.68.patch

Thanks! I've force pushed - I should have looked whether those changes are possible inside fetchpatch to start with :sweat_smile:
