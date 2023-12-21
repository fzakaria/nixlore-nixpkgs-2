From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri-url-dispatcher: init at 0.1.3
Date: Thu, 21 Dec 2023 18:03:59 +0000
Message-ID: <259377.rc1434365958@nixpkgs.nixlore.dev>
In-Reply-To: <259377.rc1434319227@nixpkgs.nixlore.dev>
References: <259377@nixpkgs.nixlore.dev> <259377.rc1434319227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259377#discussion_r1434365958
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
> @@ -0,0 +1,161 @@
> [...]
> +    guiExec=$(grep 'Exec=' $out/share/applications/lomiri-url-dispatcher-gui.desktop | cut -d'=' -f2-)
> +
> +    cat <<EOF >$guiScript
> +    #!${runtimeShell}
> +    $guiExec
> +    EOF
> +    chmod +x $guiScript
> +    substituteInPlace $out/share/applications/lomiri-url-dispatcher-gui.desktop \

> Some desktop environments like Gnome copy desktop entry files to a startup applications directory, which is a problem when the referenced store paths get garbage collected.

Shouldn't those paths only get GC'd when the packages aren't considered to be "installed" anymore? Or are they copied over once, and never again?

> Please move/copy/link the icon `share/pixmaps` and refer to it by name.

The icon is a vector graphic, not a pixel-based image format. Should it rather go to `share/icons/hicolor/scalable/apps` then?

As a soon-to-be-relevant follow-up to all of this: Many of the graphical Lomiri applications will have paths to extra graphics defined in their desktop files, i.e. for splash screens. Where should we move/link those graphics to avoid this issue, `scalable/apps` as well?

Edit: An example from [`lomiri-terminal-app`](https://github.com/NixOS/nixpkgs/pull/247112):
```
Exec=lomiri-terminal-app %u
Icon=/nix/store/cl1xank2jyng0my2wdi83gg5gx6w5in8-lomiri-terminal-app-2.0.2/share/lomiri-terminal-app/terminal-app.svg
X-Lomiri-Splash-Image=/nix/store/cl1xank2jyng0my2wdi83gg5gx6w5in8-lomiri-terminal-app-2.0.2/share/lomiri-terminal-app/terminal-app-splash.svg
```
