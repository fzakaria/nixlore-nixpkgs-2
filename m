From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: use absolute path for `dlopen()` gtk libraries
Date: Thu, 12 Aug 2021 08:59:57 +0000
Message-ID: <132183.rc687524394@nixpkgs.nixlore.dev>
In-Reply-To: <132183.patch.8d08494533bf@nixpkgs.nixlore.dev>
References: <132183@nixpkgs.nixlore.dev> <132183.patch.8d08494533bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132183#discussion_r687524394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -238,6 +238,14 @@ let
> [...]
> 
> +      sed -i                                -e 's,CHECK(!check || library);,CHECK(!check || library) << library_name;,'            \
> +                                            -e 's,"[^"]*libgio-2.0\.so,"${lib.getLib glib}/lib/libgio-2.0.so,'                     \
> +                                            -e 's,"[^"]*libgdk_pixbuf-2.0\.so,"${lib.getLib gdk-pixbuf}/lib/libgdk_pixbuf-2.0.so,' \
> +                                            -e 's,"[^"]*libgdk-3\.so,"${lib.getLib gtk3}/lib/libgdk-3.so,'                         \
> +                                            -e 's,"[^"]*libgtk-3\.so,"${lib.getLib gtk3}/lib/libgtk-3.so,'                         \
> +      ${lib.optionalString (gtk4 != null) ''-e 's,"[^"]*libgtk-4\.so,"${lib.getLib gtk4}/lib/libgtk-4.so,' ''}                     \
> +                                            ui/gtk/gtk_compat.cc

```suggestion
      sed -i ui/gtk/gtk_compat.cc \
        -e 's,CHECK(!check || library);,CHECK(!check || library) << library_name;,' \
        -e 's,"[^"]*libgio-2.0\.so,"${lib.getLib glib}/lib/libgio-2.0.so,' \
        -e 's,"[^"]*libgdk_pixbuf-2.0\.so,"${lib.getLib gdk-pixbuf}/lib/libgdk_pixbuf-2.0.so,' \
        -e 's,"[^"]*libgdk-3\.so,"${lib.getLib gtk3}/lib/libgdk-3.so,' \
        -e 's,"[^"]*libgtk-3\.so,"${lib.getLib gtk3}/lib/libgtk-3.so,' \
      ${lib.optionalString (gtk4 != null) ''-e 's,"[^"]*libgtk-4\.so,"${lib.getLib gtk4}/lib/libgtk-4.so,' ''}             
```
