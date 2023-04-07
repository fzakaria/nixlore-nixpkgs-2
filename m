From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Ipu6 continuation
Date: Fri, 07 Apr 2023 14:50:26 +0000
Message-ID: <225160.rc1160754823@nixpkgs.nixlore.dev>
In-Reply-To: <225160.patch.7b17c6722d22@nixpkgs.nixlore.dev>
References: <225160@nixpkgs.nixlore.dev> <225160.patch.7b17c6722d22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225160#discussion_r1160754823
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ipu6-camera-hal/default.nix b/pkgs/development/libraries/ipu6-camera-hal/default.nix
> @@ -52,16 +52,20 @@ stdenv.mkDerivation {
> [...]
> -      -e "s,^prefix=.*,prefix=$out," \
> -      -e "s,^exec_prefix=.*,exec_prefix=''${prefix}," \
> -      -e "s,^libdir=.*,libdir=''${prefix}/lib," \
> -      -e "s,^includedir=.*,includedir=''${prefix}/include/libcamhal," \
> -      $out/lib/pkgconfig/libcamhal.pc
> +  postPatch = ''
> +    substituteInPlace src/platformdata/PlatformData.h \
> +      --replace '/usr/share/' "$out/share/"

```suggestion
      --replace '/usr/share/' "${placeholder "out"}/share/"
```

The `$out` variable does not exist before `installPhase`.
