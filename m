From: "devholic" <devholic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter: add darwin support
Date: Fri, 13 Jan 2023 07:38:45 +0000
Message-ID: <210067.rc1069036659@nixpkgs.nixlore.dev>
In-Reply-To: <210067.rc1068813174@nixpkgs.nixlore.dev>
References: <210067@nixpkgs.nixlore.dev> <210067.rc1068813174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210067#discussion_r1069036659
X-GitHub-Login: devholic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -17,12 +17,34 @@ let
> [...]
> +        url = "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${version}-stable.tar.xz";
> +        sha256 = flutterHash.x86_64-linux;
> +      };
> +      aarch64-linux = fetchurl {
> +        url = "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${version}-stable.tar.xz";
> +        sha256 = flutterHash.aarch64-linux;
> +      };
> +      x86_64-darwin = fetchzip {

I tried to replace `fetchzip` with `fetchurl`, but the following error came out 🤔 

```
unpacking sources
unpacking source archive /nix/store/njydk0l4j8xjlah76a1261dbsrmn8drz-flutter_macos_3.3.8-stable.zip
do not know how to unpack source archive /nix/store/njydk0l4j8xjlah76a1261dbsrmn8drz-flutter_macos_3.3.8-stable.zip
error: builder for '/nix/store/qscx3g5riw142lsj75adiv3pimliprp1-flutter-3.3.8-unwrapped.drv' failed with exit code 1;
       last 3 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/njydk0l4j8xjlah76a1261dbsrmn8drz-flutter_macos_3.3.8-stable.zip
       > do not know how to unpack source archive /nix/store/njydk0l4j8xjlah76a1261dbsrmn8drz-flutter_macos_3.3.8-stable.zip
```
