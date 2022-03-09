From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Wed, 09 Mar 2022 01:05:15 +0000
Message-ID: <163352.rc822204676@nixpkgs.nixlore.dev>
In-Reply-To: <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r822204676
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --add-flags "-Dswing.aatext=true" \
> +      --add-flags "-jar $BASEDIR/${pname}.jar" \
> +      --set _JAVA_AWT_WM_NONREPARENTING 1 \
> +      --set AWT_TOOLKIT MToolkit
> +
> +    install -Dm644 ${pkgbuild}/irpf.png "$out/share/icons/hicolor/128x128/apps/irpf.png"
> +    install -Dm644 ${pkgbuild}/irpf.desktop $out/share/applications/irpf.desktop
> +    install -Dm644 ${pkgbuild}/Copyright $out/share/licenses/${pname}/Copyright

```suggestion
```
1. Remove this completely!
2. The PNG image file could be obtained by many means. Gitting an AUR is not the smartest one.
  2.1. Is this image really needed? If this is the case, copy it to the Nixpkgs tree. However I don't know if there is any copyright on this logo...
3.  The copyright file from AUR was obviously handcrafted. Being an unfree software, there is no need to keep it. In Nixpkgs we don't keep license files (except if the program install it or needs it).
4. We have our own Desktop File Generator, made with <3 in Nix. Follow the model:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/berry/default.nix

Especially:
- Add `copyDesktopItems` and `makeDesktopItem` to the argument set
- Add `makeDesktopItems` to `nativeBuildInputs` array;
- set `desktopItems` attribute accordingly.
