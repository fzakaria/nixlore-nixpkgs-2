From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxPython: 4.2.0
Date: Sun, 02 Oct 2022 12:17:00 +0000
Message-ID: <193452.rc985230424@nixpkgs.nixlore.dev>
In-Reply-To: <193452.patch.fa9b6a0a9f3a@nixpkgs.nixlore.dev>
References: <193452@nixpkgs.nixlore.dev> <193452.patch.fa9b6a0a9f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193452#discussion_r985230424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.2.nix b/pkgs/development/python-modules/wxPython/4.2.nix
> @@ -0,0 +1,106 @@
> [...]
> +  DOXYGEN = "${doxygen}/bin/doxygen";
> +
> +  preConfigure = lib.optionalString (!stdenv.isDarwin) ''
> +    substituteInPlace wx/lib/wxcairo/wx_pycairo.py \
> +      --replace '_dlls = dict()' '_dlls = {k: ctypes.CDLL(v) for k, v in [
> +        ("gdk",        "${wxGTK.gtk}/lib/libgtk-x11-3.0.so"),
> +        ("pangocairo", "${pango.out}/lib/libpangocairo-1.0.so"),
> +        ("cairoLib = None", "cairoLib = ctypes.CDLL('${cairo}/lib/libcairo.so')"),

```suggestion
        ("gdk",        "${lib.getLib wxGTK.gtk}/lib/libgtk-x11-3.0.so"),
        ("pangocairo", "${lib.getLib pango}/lib/libpangocairo-1.0.so"),
        ("cairoLib = None", "cairoLib = ctypes.CDLL('${lib.getLib cairo}/lib/libcairo.so')"),
```
