From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: fix loading svg icons
Date: Thu, 07 Oct 2021 14:59:34 +0000
Message-ID: <139517.rc724267048@nixpkgs.nixlore.dev>
In-Reply-To: <139517.patch.516570d972f6@nixpkgs.nixlore.dev>
References: <139517@nixpkgs.nixlore.dev> <139517.patch.516570d972f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139517#discussion_r724267048
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -105,7 +106,11 @@ python3Packages.buildPythonApplication rec {
>    # do not double wrap
>    dontWrapGApps = true;
>    preFixup = ''
> -    makeWrapperArgs+=("''${gappsWrapperArgs[@]}" --prefix PATH : "${lib.makeBinPath [ wmctrl ]}")
> +    makeWrapperArgs+=(
> +     "''${gappsWrapperArgs[@]}"
> +     --prefix PATH : "${lib.makeBinPath [ wmctrl ]}"
> +     --set GDK_PIXBUF_MODULE_FILE ${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache

by adding `gdk-pixbuf` to nativeBuildInputs we get its hook and set this in gappsWrapperArgs

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh

```
export GDK_PIXBUF_MODULE_FILE='/nix/store/gmnbfr17y1zjc2kz4ahms1k0fsf0jsxq-librsvg-2.50.7/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'
```
