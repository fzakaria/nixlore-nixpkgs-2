From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xournalpp crashes complaining on missing icons
Date: Sat, 16 Apr 2022 04:52:43 +0000
Message-ID: <163107.c1100569484@nixpkgs.nixlore.dev>
In-Reply-To: <163107@nixpkgs.nixlore.dev>
References: <163107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163107#issuecomment-1100569484
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the relevant resource, it looks like it has an incorrect MIME type:

![image-missing resource in GTK inspector with shared-mime-info not present in XDG_DATA_DIRS](https://user-images.githubusercontent.com/705123/163661515-bc641d26-16bc-4384-ae0e-719e129f2af7.png)

Compared to when running in GNOME:

![image-missing resource in GTK inspector with shared-mime-info and adwaita-icon-theme present in XDG_DATA_DIRS](https://user-images.githubusercontent.com/705123/163661490-e288279d-5c98-46f4-9aa6-a97be8ec6f5b.png)

The following also seems to work:

```sh
env XDG_DATA_DIRS=$(nix-build -A shared-mime-info)/share:$(nix-build -A gnome.adwaita-icon-theme)/share $(nix-build -A xournalpp)/bin/xournalpp
```

Though weirdly, just `shared-mime-info` fails with the same error:

```
Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme Adwaita (gtk-icon-theme-error-quark, 0)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme Adwaita (gtk-icon-theme-error-quark, 0)
```

We need to trace it with `gdb` to find out why the error is thrown here:

https://gitlab.gnome.org/GNOME/gtk/-/blob/a47f81804deb6f2d6dbfcac29b44f77ea17186f4/gtk/gtkicontheme.c#L2355

But if you just want to get it working, I would try something like

```nix
environment.systemPackages = [
  pkgs.gnome.adwaita-icon-theme
  pkgs.shared-mime-info
];
environment.pathsToLink = [
  "/share/icons"
  "/share/mime"
];
```
