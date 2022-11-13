From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraspberrypi: build all binaries on 32-bit ARM
Date: Sun, 13 Nov 2022 13:33:29 +0000
Message-ID: <200778.rc1020904074@nixpkgs.nixlore.dev>
In-Reply-To: <200778.patch.89afe706797a@nixpkgs.nixlore.dev>
References: <200778@nixpkgs.nixlore.dev> <200778.patch.89afe706797a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200778#discussion_r1020904074
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libraspberrypi/default.nix b/pkgs/development/libraries/libraspberrypi/default.nix
> @@ -16,17 +16,11 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> -
>    nativeBuildInputs = [ cmake pkg-config ];
>    cmakeFlags = [
> -    (if (stdenv.hostPlatform.isAarch64) then "-DARM64=ON" else "-DARM64=OFF")
> +    # -DARM64=ON disables all targets that only build on 32-bit ARM; this allows
> +    # the package to build on aarch64 and other architectures
> +    (if !(stdenv.hostPlatform.isAarch32) then "-DARM64=ON" else "-DARM64=OFF")

```suggestion
    "-DARM64=${if stdenv.hostPlatform.isAarch32 then "OFF" else "ON"}"
```
