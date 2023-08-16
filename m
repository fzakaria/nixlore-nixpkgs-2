From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Wed, 16 Aug 2023 05:37:32 +0000
Message-ID: <248972.rc1295399740@nixpkgs.nixlore.dev>
In-Reply-To: <248972.rc1295143478@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev> <248972.rc1295143478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#discussion_r1295399740
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix b/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix
> @@ -0,0 +1,66 @@
> [...]
> +  postInstall = ''
> +    install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl.desktop" -t "$out/share/applications/"
> +    install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl.metainfo.xml" -t "$out/share/metainfo/"
> +    install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl.png" -t "$out/share/icons/hicolor/256x256/apps/"
> +    install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl.svg" -t "$out/share/icons/hicolor/scalable/apps/"
> +  '';
> +
> +  dontWrapQtApps = true;

There were 2 layers of wrappers with that binary: the Python wrapper and the Qt wrapper.

```
↪ env LANG=C ls -ahl /nix/store/54dx6wafi9850ci9kshs3n1s2sqr4mfg-coolercontrol-0.17.0/bin/
total 40K
dr-xr-xr-x 2 root root   96 Jan  1  1970 .
dr-xr-xr-x 6 root root   60 Jan  1  1970 ..
-r-xr-xr-x 1 root root 4.1K Jan  1  1970 ..coolercontrol-wrapped-wrapped
-r-xr-xr-x 1 root root  16K Jan  1  1970 .coolercontrol-wrapped
-r-xr-xr-x 1 root root  16K Jan  1  1970 coolercontrol
```

This just disables the automatic wrapping of the Qt one, and the `preFixup` line consolidates its `makeWrapper` flags into the options for the Python one. Manual entry for this: [When using `wrapGAppsHook` with special derivers you can end up with double wrapped binaries.](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-double-wrapped)
