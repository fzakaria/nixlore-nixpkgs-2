From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: Fix X11 video / Vulkan hardware acceleration
Date: Fri, 24 Mar 2023 10:25:43 +0000
Message-ID: <222718.rc1147390078@nixpkgs.nixlore.dev>
In-Reply-To: <222718.patch.f01d7a521204@nixpkgs.nixlore.dev>
References: <222718@nixpkgs.nixlore.dev> <222718.patch.f01d7a521204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222718#discussion_r1147390078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -68,6 +72,12 @@ in stdenv.mkDerivation rec {
> [...]
>          opt/${vivaldiName}/$f
>      done
> +
> +    for f in libGLESv2.so libqt5_shim.so ; do
> +      patchelf \
> +        --set-rpath "${libPath}" \
> +        opt/${vivaldiName}/$f
> +    done

```suggestion
    for f in libGLESv2.so libqt5_shim.so; do
      patchelf --set-rpath "${libPath}" opt/${vivaldiName}/$f
    done
```
nit
