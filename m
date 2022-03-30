From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at 0.19.2
Date: Wed, 30 Mar 2022 01:20:22 +0000
Message-ID: <166081.rc838030070@nixpkgs.nixlore.dev>
In-Reply-To: <166081.patch.e02aaed085e0@nixpkgs.nixlore.dev>
References: <166081@nixpkgs.nixlore.dev> <166081.patch.e02aaed085e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166081#discussion_r838030070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/default.nix b/pkgs/games/xash3d/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +      ''
> +    else if stdenv.hostPlatform.system == "i686-linux" then
> +      ''
> +        cmake -DHL_SDK_DIR=$hlsdk -DXASH_SDL=yes -DXASH_VGUI=no -S $xash3d  -B $name/xash3d
> +        cmake -S $hlsdk -B $name/hlsdk
> +      ''
> +    else
> +      throw "Unsupported platform ${stdenv.hostPlatform.system}";

```suggestion
  configurePhase =  ''
    cmake -DHL_SDK_DIR=$hlsdk -DXASH_SDL=yes -DXASH_VGUI=no -S $xash3d  -B $name/xash3d ${lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") "-DXASH_64BIT=1"}
    cmake -S $hlsdk -B $name/hlsdk ${lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") "-D64BIT=1"}
  ''
```
Please also use cmakeFlags.
