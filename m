From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser crashes on file dialog
Date: Sun, 09 Apr 2023 09:02:44 +0000
Message-ID: <168484.c1501080778@nixpkgs.nixlore.dev>
In-Reply-To: <168484@nixpkgs.nixlore.dev>
References: <168484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168484#issuecomment-1501080778
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was affecting me also in other applicaitons (`vlc`, `pircard`). I had to set `xdg.systemDirs.data` with home manager to
         
```nix
  xdg.systemDirs.data = [ "${gtk3}/share/gsettings-schemas/gtk+3-${gtk3.version}"
                          "${gsettings-desktop-schemas}/share/gsettings-schemas/gsettings-desktop-schemas-${gsettings-desktop-schemas.version}" ];
```

Setting `GIO_EXTRA_MODULES` and `GDK_PIXBUF_MODULE_FILE` is unnecessary, because they are correctly set by the `qutebrowser` executable (and I guess also by the other executables because I did not experience any problems).

Let me know if we should inform the Home Manager guys. I think this is ultimately caused by the `  qt.platformTheme = "gnome";` setting.
