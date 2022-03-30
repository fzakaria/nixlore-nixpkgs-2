From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at 0.19.2
Date: Wed, 30 Mar 2022 01:22:00 +0000
Message-ID: <166081.rc838030659@nixpkgs.nixlore.dev>
In-Reply-To: <166081.patch.e02aaed085e0@nixpkgs.nixlore.dev>
References: <166081@nixpkgs.nixlore.dev> <166081.patch.e02aaed085e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166081#discussion_r838030659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/default.nix b/pkgs/games/xash3d/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +        install -D $name/hlsdk/dlls/hl.so $out/bin/dlls/hl_i386.so
> +
> +        ln -s $valve $out/bin/valve
> +z
> +        wrapProgram $out/bin/xash3d --prefix LD_LIBRARY_PATH : $out/bin
> +      ''
> +    else
> +      throw "Unsupported platform ${stdenv.hostPlatform.system}";

```suggestion
  installPhase = ''
    install -D $name/xash3d/engine/libxash.so $out/bin/libxash.so
    install -D $name/xash3d/game_launch/xash3d $out/bin/xash3d
    install -D $name/xash3d/mainui/libxashmenu64.so $out/bin/libxashmenu${lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux")"64"}.so

    install -D $name/hlsdk/cl_dll/client.so $out/bin/cl_dlls/client${lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux")"64"}.so
    install -D $name/hlsdk/dlls/hl.so $out/bin/dlls/hl_i386.so

    ln -s $valve $out/bin/valve

    wrapProgram $out/bin/xash3d --prefix LD_LIBRARY_PATH : $out/bin
  ''
```
