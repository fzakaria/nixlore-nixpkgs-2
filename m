From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] z3: use cmake build system
Date: Tue, 30 Nov 2021 19:41:47 +0000
Message-ID: <147853.rc759603964@nixpkgs.nixlore.dev>
In-Reply-To: <147853.patch.e85edde991e8@nixpkgs.nixlore.dev>
References: <147853@nixpkgs.nixlore.dev> <147853.patch.e85edde991e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147853#discussion_r759603964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
> @@ -29,43 +28,20 @@ stdenv.mkDerivation rec {
> [...]
> -    moveToOutput "lib/libz3java.${stdenv.hostPlatform.extensions.sharedLibrary}" "$java"
> -  '';
> +  cmakeFlags = []
> +    ++ optional javaBindings ''
> +        -DZ3_BUILD_JAVA_BINDINGS=True
> +        -DZ3_INSTALL_JAVA_BINDINGS=True
> +       ''
> +  ;

```suggestion
  cmakeFlags = lib.optionals javaBindings [
    "-DZ3_BUILD_JAVA_BINDINGS=True"
    "-DZ3_INSTALL_JAVA_BINDINGS=True"
  ];
```
