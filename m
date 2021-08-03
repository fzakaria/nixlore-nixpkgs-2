From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyper: 3.0.2 -> 3.1.2 and fix for desktop files
Date: Tue, 03 Aug 2021 14:32:17 +0000
Message-ID: <132395.rc681818085@nixpkgs.nixlore.dev>
In-Reply-To: <132395.patch.1670ce389b07@nixpkgs.nixlore.dev>
References: <132395@nixpkgs.nixlore.dev> <132395.patch.1670ce389b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132395#discussion_r681818085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/hyper/default.nix b/pkgs/applications/terminal-emulators/hyper/default.nix
> @@ -1,36 +1,58 @@
> [...]
>      mv opt "$out/"
>      ln -s "$out/opt/Hyper/hyper" "$out/bin/hyper"
>      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath "${libPath}:$out/opt/Hyper:\$ORIGIN" "$out/opt/Hyper/hyper"
>      mv usr/* "$out/"
> +    copyDesktopItems ${desktopItem}/share/applications/* $out/share/applications/
>    '';
> +
> +  desktopItems = [ desktopItem ];

```suggestion
  desktopItems = [
    (makeDesktopItem {
      type = "Application";
      name = "hyper";
      desktopName = "Hyper";
      genericName = "Hyper Terminal";
      exec = "hyper";
      icon = "hyper";
      categories = "System;TerminalEmulator;";
    })
  ];
```
