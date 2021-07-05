From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Mon, 05 Jul 2021 13:58:24 +0000
Message-ID: <121711.rc663952845@nixpkgs.nixlore.dev>
In-Reply-To: <121711.r699207893@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev> <121711.r699207893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#discussion_r663952845
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/textext.nix b/pkgs/applications/graphics/inkscape/extensions/textext.nix
> @@ -0,0 +1,75 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/share/inkscape/extensions
> +    cp -r dist/textext $out/share/inkscape/extensions
> +
> +    substituteInPlace $out/share/inkscape/extensions/textext/base.py \
> +      --replace PDFLATEX_PLACEHOLDER ${texlive-combined}/bin/pdflatex \
> +      --replace LUALATEX_PLACEHOLDER ${texlive-combined}/bin/lualatex

Is it possible to do perform this replacement on the source in `postPatch` instead?
That would seem more robust, in case `pyc` files are produced, now or in a possible future.
