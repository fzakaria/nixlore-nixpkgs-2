From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ffmpeg-full: better support for cross-compilation to windows, add openh264
Date: Sun, 09 Jan 2022 06:03:19 +0000
Message-ID: <153863.rc780738875@nixpkgs.nixlore.dev>
In-Reply-To: <153863.patch.3cd7ed9ca96c@nixpkgs.nixlore.dev>
References: <153863@nixpkgs.nixlore.dev> <153863.patch.3cd7ed9ca96c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153863#discussion_r780738875
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -143,7 +144,10 @@ stdenv.mkDerivation rec {
>      patchShebangs glib/gen-unicode-tables.pl
>      patchShebangs tests/gen-casefold-txt.py
>      patchShebangs tests/gen-casemap-txt.py
> -  '';
> +  '' + (if stdenv.hostPlatform.isWindows then ''
> +    substituteInPlace gio/win32/meson.build \
> +      --replace "libintl, " ""
> +  '' else "");

```suggestion
  '' + lib.optionalString stdenv.hostPlatform.isWindows ''
    substituteInPlace gio/win32/meson.build \
      --replace "libintl, " ""
  '';
```
