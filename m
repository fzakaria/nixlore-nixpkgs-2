From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] util-linux: 2.38.1 -> 2.39, add darwin support
Date: Sun, 21 May 2023 12:21:44 +0000
Message-ID: <232713.rc1199756247@nixpkgs.nixlore.dev>
In-Reply-To: <232713.patch.b1a49db9145f@nixpkgs.nixlore.dev>
References: <232713@nixpkgs.nixlore.dev> <232713.patch.b1a49db9145f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232713#discussion_r1199756247
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -33,23 +35,24 @@ stdenv.mkDerivation rec {
> [...]
> -      --replace "/bin/login" "${shadow}/bin/login"
>      substituteInPlace sys-utils/eject.c \
>        --replace "/bin/umount" "$bin/bin/umount"
> -  '';
> +  '' + (if shadowSupport then ''
> +    substituteInPlace include/pathnames.h \
> +      --replace "/bin/login" "${shadow}/bin/login"
> +  '' else "");

```suggestion
  '' + lib.optionalString shadowSupport ''
    substituteInPlace include/pathnames.h \
      --replace "/bin/login" "${shadow}/bin/login"
  '';
```
