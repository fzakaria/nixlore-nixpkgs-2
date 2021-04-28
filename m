From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.nautilus-python: no module named gi
Date: Wed, 28 Apr 2021 21:51:05 +0000
Message-ID: <121077.c828804185@nixpkgs.nixlore.dev>
In-Reply-To: <121077@nixpkgs.nixlore.dev>
References: <121077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121077#issuecomment-828804185
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if it ever worked. The shared module links against pygobject but that still does not have  to mean the gi module will be available on Python side. Maybe we need something like the following:

```patch
--- a/pkgs/desktops/gnome-3/core/nautilus/default.nix
+++ b/pkgs/desktops/gnome-3/core/nautilus/default.nix
@@ -90,6 +90,8 @@ stdenv.mkDerivation rec {
 
   preFixup = ''
     gappsWrapperArgs+=(
+      # Allow nautilus-python to find gi
+      --prefix PYTHONPATH : "${python3.withPackages (pp: [ pp.pygobject3 ])}/${python3.sitePackages}"
       # Thumbnailers
       --prefix XDG_DATA_DIRS : "${gdk-pixbuf}/share"
       --prefix XDG_DATA_DIRS : "${librsvg}/share"
```

At least until we have `nautilus-with-extensions`.

https://github.com/NixOS/nixpkgs/blob/d600f006643e074c2ef1d72e462e218b647a096c/nixos/modules/services/x11/desktop-managers/gnome3.nix#L447
