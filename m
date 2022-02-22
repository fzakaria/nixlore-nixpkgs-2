From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxPython: 4.1.0 -> 4.1.1
Date: Tue, 22 Feb 2022 06:03:05 +0000
Message-ID: <135607.rc811601988@nixpkgs.nixlore.dev>
In-Reply-To: <135607.patch.e559b4ee74a1@nixpkgs.nixlore.dev>
References: <135607@nixpkgs.nixlore.dev> <135607.patch.e559b4ee74a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135607#discussion_r811601988
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.1.nix b/pkgs/development/python-modules/wxPython/4.1.nix
> @@ -13,62 +13,84 @@
> [...]
>    preConfigure = lib.optionalString (!stdenv.isDarwin) ''
> -    substituteInPlace wx/lib/wxcairo/wx_pycairo.py \
> -      --replace 'cairoLib = None' 'cairoLib = ctypes.CDLL("${cairo}/lib/libcairo.so")'
>      substituteInPlace wx/lib/wxcairo/wx_pycairo.py \
>        --replace '_dlls = dict()' '_dlls = {k: ctypes.CDLL(v) for k, v in [
>          ("gdk",        "${wxGTK.gtk}/lib/libgtk-x11-3.0.so"),
>          ("pangocairo", "${pango.out}/lib/libpangocairo-1.0.so"),
> +        ("cairoLib = None", "cairoLib = ctypes.CDLL('${cairo}/lib/libcairo.so')"),

This part does not seem to be correct — the text ends up being included in the Python code, while the original suggestion was to add a pair of arguments to `substituteInPlace`, so that one call will perform two replacements in separate parts of the same file.
