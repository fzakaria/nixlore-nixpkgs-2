From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser crashes on file dialog
Date: Fri, 09 Feb 2024 12:48:50 +0000
Message-ID: <168484.c1935872274@nixpkgs.nixlore.dev>
In-Reply-To: <168484@nixpkgs.nixlore.dev>
References: <168484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168484#issuecomment-1935872274
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wrapped qutebrowser with these variables like so:
> 
> ```nix
> (writeShellScriptBin "qutebrowser" ''
>         export GIO_EXTRA_MODULES='${dconf}/lib/gio/modules'
>         export GDK_PIXBUF_MODULE_FILE='${librsvg}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'
>         export XDG_DATA_DIRS='${gtk3}/share/gsettings-schemas/gtk+3-${gtk3.version}:${gsettings-desktop-schemas}/share/gsettings-schemas/gsettings-desktop-schemas-${gsettings-desktop-schemas.version}'
>         ${qutebrowser}/bin/qutebrowser "$@"
>       '')
> ```
> 
> And file picker shows up without crashes, thanks!

Try `WrapGAppsHook`?
