From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter: add darwin support
Date: Wed, 05 Jul 2023 11:19:25 +0000
Message-ID: <210067.rc1252959345@nixpkgs.nixlore.dev>
In-Reply-To: <210067.patch.77702747e7f2@nixpkgs.nixlore.dev>
References: <210067@nixpkgs.nixlore.dev> <210067.patch.77702747e7f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210067#discussion_r1252959345
X-GitHub-Login: hacker1024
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

Why is this `rec`? Why the change to `fetchurl`?
