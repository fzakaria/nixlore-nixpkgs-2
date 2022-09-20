From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Tue, 20 Sep 2022 13:57:53 +0000
Message-ID: <185825.rc975402070@nixpkgs.nixlore.dev>
In-Reply-To: <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r975402070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  postFixup = lib.optionalString (pkgName == "fteqw") ''
> +      patchelf \
> +        --add-needed ${pkgs.SDL2}/lib/libSDL2.so \
> +        --add-needed ${pkgs.libGL}/lib/libGLX.so \
> +        --add-needed ${pkgs.libGL}/lib/libGL.so \
> +        --add-needed ${pkgs.gnutls.out}/lib/libgnutls.so \
> +        --add-needed ${pkgs.vulkan-loader}/lib/libvulkan.so \
> +        $out/bin/${pkgName}

```suggestion
    patchelf $out/bin/${pname} \
      --add-needed ${lib.getLib SDL2}/lib/libSDL2.so \
      --add-needed ${lib.getLib libGL}/lib/libGLX.so \
      --add-needed ${lib.getLib libGL}/lib/libGL.so \
      --add-needed ${lib.getLib gnutls}/lib/libgnutls.so \
      --add-needed ${lib.getLib vulkan-loader}/lib/libvulkan.so \
```
