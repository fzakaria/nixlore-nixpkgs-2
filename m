From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Mon, 05 Jul 2021 14:41:54 +0000
Message-ID: <121711.rc663981997@nixpkgs.nixlore.dev>
In-Reply-To: <121711.rc663952845@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev> <121711.rc663952845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#discussion_r663981997
X-GitHub-Login: jtojnar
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

Even nicer would be using `substituteAll` on the patch itself.
