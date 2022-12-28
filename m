From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Wed, 28 Dec 2022 17:27:02 +0000
Message-ID: <207534.rc1058494088@nixpkgs.nixlore.dev>
In-Reply-To: <207534.patch.7664296eed31@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.patch.7664296eed31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1058494088
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eglexternalplatform/default.nix b/pkgs/development/libraries/eglexternalplatform/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    cp interface/eglexternalplatform.h "$out/include/"
> +    cp interface/eglexternalplatformversion.h "$out/include/"
> +
> +    substituteInPlace eglexternalplatform.pc \
> +      --replace "/usr/include/EGL" "$out/include"
> +    mkdir -p "$out/share/pkgconfig"
> +    cp eglexternalplatform.pc "$out/share/pkgconfig/"
> +  '';

I know you're just moving this code into a separate file but might as well improve it a tiny bit: When overriding an entire phase, the pre & post hooks should be run.

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p "$out/include/"
    cp interface/eglexternalplatform.h "$out/include/"
    cp interface/eglexternalplatformversion.h "$out/include/"

    substituteInPlace eglexternalplatform.pc \
      --replace "/usr/include/EGL" "$out/include"
    mkdir -p "$out/share/pkgconfig"
    cp eglexternalplatform.pc "$out/share/pkgconfig/"

    runHook postInstall
  '';
```
