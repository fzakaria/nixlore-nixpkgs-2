From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdf2docx init
Date: Thu, 24 Aug 2023 04:10:33 +0000
Message-ID: <250929.rc1303774687@nixpkgs.nixlore.dev>
In-Reply-To: <250929.patch.8fa6057e77d4@nixpkgs.nixlore.dev>
References: <250929@nixpkgs.nixlore.dev> <250929.patch.8fa6057e77d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250929#discussion_r1303774687
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdf2docx/default.nix b/pkgs/development/python-modules/pdf2docx/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    python-docx
> +  ];
> +
> +  postInstall = lib.optionalString stdenv.isLinux ''
> +    # on linux the icon file can only be xbm format
> +    convert $out/lib/${python.libPrefix}/site-packages/pdf2docx/gui/icon.ico \
> +      $out/lib/${python.libPrefix}/site-packages/pdf2docx/gui/icon.xbm
> +    substituteInPlace $out/lib/${python.libPrefix}/site-packages/pdf2docx/gui/App.py \

```suggestion
    convert $out/${python.sitePackages}/pdf2docx/gui/icon.ico \
      $out/${python.sitePackages}/pdf2docx/gui/icon.xbm
    substituteInPlace $out/${python.sitePackages}/pdf2docx/gui/App.py \
```
