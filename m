From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter: add darwin support
Date: Fri, 13 Jan 2023 10:39:53 +0000
Message-ID: <210067.rc1069226179@nixpkgs.nixlore.dev>
In-Reply-To: <210067.rc1068813174@nixpkgs.nixlore.dev>
References: <210067@nixpkgs.nixlore.dev> <210067.rc1068813174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210067#discussion_r1069226179
X-GitHub-Login: wegank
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

Oh, I guess you need to add `unzip` to `nativeBuildInputs`.
