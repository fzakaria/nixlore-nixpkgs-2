From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add aarch64-darwin support
Date: Thu, 03 Nov 2022 18:41:15 +0000
Message-ID: <196133.rc1013278832@nixpkgs.nixlore.dev>
In-Reply-To: <196133.patch.cd09fd59c704@nixpkgs.nixlore.dev>
References: <196133@nixpkgs.nixlore.dev> <196133.patch.cd09fd59c704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196133#discussion_r1013278832
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -17,12 +17,23 @@ let
> [...]
> +    src = rec {
> +      x86_64-linux = fetchurl {
> +        url = "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${version}-stable.tar.xz";
> +        sha256 = flutterHash.linux;
> +      };
> +      aarch64-linux = x86_64-linux;
> +      aarch64-darwin = fetchzip {
> +        url = "https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_${if stdenv.hostPlatform.isAarch64 then "arm64_" else ""}${version}-stable.zip";

```suggestion
        url = "https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_${lib.optionalString stdenv.hostPlatform.isAarch64 "arm64_"}${version}-stable.zip";
```
