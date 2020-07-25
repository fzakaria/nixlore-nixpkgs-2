From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.atril: add support for more filetypes
Date: Sat, 25 Jul 2020 23:06:10 +0000
Message-ID: <93851.rc460455322@nixpkgs.nixlore.dev>
In-Reply-To: <93851.patch.de98a638213a@nixpkgs.nixlore.dev>
References: <93851@nixpkgs.nixlore.dev> <93851.patch.de98a638213a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93851#discussion_r460455322
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/atril/default.nix b/pkgs/desktops/mate/atril/default.nix
> @@ -26,6 +47,18 @@ stdenv.mkDerivation rec {
> [...]
>      hicolor-icon-theme
>      texlive.bin.core  # for synctex, used by the pdf back-end
> +    (optionals (enableDjvu) djvulibre)
> +    (optionals (enableEpub) webkitgtk)
> +    (optionals (enablePostScript) libspectre)
> +    (optionals (enableXps) libgxps)
> +  ];
> +

`optionals` always returns a list. When its condition is false, the list is empty. Otherwise it has one element. Therefore it is not approppriate inside the list of build dependences. Instead the result of `optionals` should be appended to a list with the other elements.

Something like this:

``` nix
  buildInputs = [
    gtk3
    glib
    itstool
    libsecret
    libxml2
    poppler
    mate.caja
    mate.mate-desktop
    hicolor-icon-theme
    texlive.bin.core  # for synctex, used by the pdf back-end
  ]
  ++ optionals enableDjvu djvulibre
  ++ optionals enableEpub webkitgtk
  ++ optionals enablePostScript libspectre
  ++ optionals enableXps libgxps
  ;
```

`optionals` is documented at https://nixos.org/nixpkgs/manual/#sec-functions-library
