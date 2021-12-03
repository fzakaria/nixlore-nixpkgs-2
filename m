From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.x11-gestures: can't find Touchegg
Date: Fri, 03 Dec 2021 16:13:15 +0000
Message-ID: <148457.rc762067196@nixpkgs.nixlore.dev>
In-Reply-To: <148457.patch.d205f7e6af01@nixpkgs.nixlore.dev>
References: <148457@nixpkgs.nixlore.dev> <148457.patch.d205f7e6af01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148457#discussion_r762067196
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -47,4 +48,12 @@ super: lib.trivial.pipe super [
> [...]
>      meta.maintainers = with lib.maintainers; [ rhoriguchi ];
>    }))
> +
> +  (patchExtension "x11gestures@joseexposito.github.io" (old: {
> +    # Extension can't find Touchegg
> +    # https://github.com/NixOS/nixpkgs/issues/137621
> +    postPatch = ''
> +      substituteInPlace "src/touchegg/ToucheggConfig.js" --replace "GLib.build_filenamev([GLib.DIR_SEPARATOR_S, 'usr', 'share', 'touchegg', 'touchegg.conf'])" "'${touchegg}/share/touchegg/touchegg.conf'"

```suggestion
      substituteInPlace "src/touchegg/ToucheggConfig.js" \
        --replace "GLib.build_filenamev([GLib.DIR_SEPARATOR_S, 'usr', 'share', 'touchegg', 'touchegg.conf'])" "'${touchegg}/share/touchegg/touchegg.conf'"
```
