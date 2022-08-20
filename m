From: "osama-re" <osama-re@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zathura` fails to build
Date: Sat, 20 Aug 2022 17:02:55 +0000
Message-ID: <187305.c1221367814@nixpkgs.nixlore.dev>
In-Reply-To: <187305@nixpkgs.nixlore.dev>
References: <187305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187305#issuecomment-1221367814
X-GitHub-Login: osama-re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using the patch with this overlay

``` nix
final: prev: rec {
  zathuraPkgs = rec {
    inherit
      (prev.zathuraPkgs)
      gtk
      zathura_djvu
      zathura_pdf_poppler
      zathura_ps
      zathura_core
      zathura_cb
      ;

    zathura_pdf_mupdf = prev.zathuraPkgs.zathura_pdf_mupdf.overrideAttrs (o: {
      patches = [./fix-fz_search_stext_page.patch];
    });

    zathuraWrapper = prev.zathuraPkgs.zathuraWrapper.overrideAttrs (o: {
      paths = [
        zathura_core.man
        zathura_core.dev
        zathura_core.out
        zathura_djvu
        zathura_ps
        zathura_cb
        zathura_pdf_mupdf
      ];
    });
  };

  zathura = zathuraPkgs.zathuraWrapper;
}
```

Is there a better way of overriding ```zathuraPkgs``` without hardcoding the plugins?
