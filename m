From: "devholic" <devholic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter: add darwin support
Date: Wed, 05 Jul 2023 13:03:10 +0000
Message-ID: <210067.rc1253078474@nixpkgs.nixlore.dev>
In-Reply-To: <210067.rc1252959345@nixpkgs.nixlore.dev>
References: <210067@nixpkgs.nixlore.dev> <210067.rc1252959345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210067#discussion_r1253078474
X-GitHub-Login: devholic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -21,12 +21,34 @@ let
> [...]
> +            };
>            };
>          };
> -        src = fetchzip {
> -          url = "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${version}-stable.tar.xz";
> -          sha256 = hash;
> -        };
> +        src = rec {

Removed `rec` and replace `fetchurl` with `fetchzip` 🙏
