From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice: wrap correctly and force xcb since onlyoffice doesn't
Date: Tue, 28 Sep 2021 17:17:45 +0000
Message-ID: <139786.rc717793163@nixpkgs.nixlore.dev>
In-Reply-To: <139786.patch.c75c37de7ef7@nixpkgs.nixlore.dev>
References: <139786@nixpkgs.nixlore.dev> <139786.patch.c75c37de7ef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139786#discussion_r717793163
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/onlyoffice-bin/default.nix b/pkgs/applications/office/onlyoffice-bin/default.nix
> @@ -147,18 +147,20 @@ stdenv.mkDerivation rec {
> [...]
>      runHook postInstall
>    '';
>  
>    preFixup = ''
> -    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "${runtimeLibs}" )
> +    gappsWrapperArgs+=(
> +      --prefix LD_LIBRARY_PATH : "${runtimeLibs}" \
> +      --set QT_XKB_CONFIG_ROOT ${xkeyboard_config}/share/X11/xkb \

While we're at it, might as well quote it for shell scripting properness:

```suggestion
      --set QT_XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb" \
```
