From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qtile: 0.22.1 -> 0.23.0
Date: Mon, 25 Sep 2023 10:22:44 +0000
Message-ID: <257211.rc1335691218@nixpkgs.nixlore.dev>
In-Reply-To: <257211.patch.80ab54b3afb7@nixpkgs.nixlore.dev>
References: <257211@nixpkgs.nixlore.dev> <257211.patch.80ab54b3afb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257211#discussion_r1335691218
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -48,6 +51,9 @@ buildPythonPackage rec {
>        --replace libpango-1.0.so.0 ${pango.out}/lib/libpango-1.0.so.0
>      substituteInPlace libqtile/backend/x11/xcursors.py \
>        --replace libxcb-cursor.so.0 ${xcbutilcursor.out}/lib/libxcb-cursor.so.0
> +    substituteInPlace libqtile/backend/wayland/cffi/build.py \
> +        --replace /usr/include/pixman-1 ${pixman.outPath}/include \
> +        --replace /usr/include/libdrm ${libdrm.dev.outPath}/include/libdrm

```suggestion
        --replace /usr/include/libdrm ${lib.getDev libdrm}/include/libdrm
```
