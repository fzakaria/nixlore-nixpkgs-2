From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.16.0 -> 0.18.4
Date: Mon, 27 Feb 2023 23:29:57 +0000
Message-ID: <214799.rc1119420780@nixpkgs.nixlore.dev>
In-Reply-To: <214799.patch.34b27d45c174@nixpkgs.nixlore.dev>
References: <214799@nixpkgs.nixlore.dev> <214799.patch.34b27d45c174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214799#discussion_r1119420780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/libcbs.nix b/pkgs/servers/sunshine/libcbs.nix
> @@ -0,0 +1,61 @@
> [...]
> +    substituteInPlace cmake/ffmpeg_cbs.cmake \
> +      --replace '--enable-static' '--enable-shared --enable-pic' \
> +      --replace 'add_library(cbs' 'add_library(cbs SHARED' \
> +      --replace 'libcbs.a' 'libcbs.so'
> +
> +  '';
> +
> +  patches = [ "ffmpeg_patches/cbs/01-explicit-intmath.patch" "ffmpeg_patches/cbs/02-include-cbs-config.patch" "ffmpeg_patches/cbs/03-remove-register.patch" "ffmpeg_patches/cbs/04-size-specifier.patch" ];

```suggestion
  patches = [
    "ffmpeg_patches/cbs/01-explicit-intmath.patch"
    "ffmpeg_patches/cbs/02-include-cbs-config.patch"
    "ffmpeg_patches/cbs/03-remove-register.patch"
    "ffmpeg_patches/cbs/04-size-specifier.patch"
  ];
```
