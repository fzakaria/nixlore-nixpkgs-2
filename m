From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.37.116 -> 1.38.109 and fix VAAPI/Vulkan
Date: Fri, 29 Apr 2022 15:06:26 +0000
Message-ID: <170655.rc861895337@nixpkgs.nixlore.dev>
In-Reply-To: <170655.patch.0c5dc9c01ac7@nixpkgs.nixlore.dev>
References: <170655@nixpkgs.nixlore.dev> <170655.patch.0c5dc9c01ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170655#discussion_r861895337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -161,8 +164,19 @@ stdenv.mkDerivation rec {
> [...]
> +    ${optionalString (disableFeatures != []) ''
> +      gappsWrapperArgs+=(--add-flags "--disable-features=${strings.concatStringsSep "," disableFeatures}")
> +    ''}
> +    gappsWrapperArgs+=(--add-flags ${escapeShellArg commandLineArgs})
>      gappsWrapperArgs+=(--add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland}}")
> +    ${optionalString vulkanSupport ''
> +      gappsWrapperArgs+=(--prefix XDG_DATA_DIRS  : "${ addOpenGLRunpath.driverLink }/share" )
> +    ''}

```suggestion
    gappsWrapperArgs+=(
      --prefix LD_LIBRARY_PATH : ${rpath}
      --prefix PATH : ${binpath}
    ${optionalString (enableFeatures != []) ''
      --add-flags "--enable-features=${strings.concatStringsSep "," enableFeatures}"
    ''}
    ${optionalString (disableFeatures != []) ''
      --add-flags "--disable-features=${strings.concatStringsSep "," disableFeatures}"
    ''}
      --add-flags ${escapeShellArg commandLineArgs}
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland}}"
    ${optionalString vulkanSupport ''
      --prefix XDG_DATA_DIRS  : "${ addOpenGLRunpath.driverLink }/share"
    ''}
    )
```
