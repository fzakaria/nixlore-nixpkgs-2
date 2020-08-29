From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k2pdfopt: 2.51a -> 2.53
Date: Sat, 29 Aug 2020 02:43:18 +0000
Message-ID: <93631.rc479597358@nixpkgs.nixlore.dev>
In-Reply-To: <93631.rc479511172@nixpkgs.nixlore.dev>
References: <93631@nixpkgs.nixlore.dev> <93631.rc479511172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93631#discussion_r479597358
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k2pdfopt/default.nix b/pkgs/applications/misc/k2pdfopt/default.nix
> @@ -11,44 +11,119 @@
> [...]
> +      patchCommands = ''
> +        cp ${k2pdfopt_src}/mupdf_mod/{filter-basic,font,stext-device,string}.c ./source/fitz/
> +        cp ${k2pdfopt_src}/mupdf_mod/pdf-* ./source/pdf/
> +      '';
> +    };
> +    mupdf_modded = mupdf.overrideAttrs ({ patches ? [], ... }: {
> +      patches = patches ++ [ mupdf_patch ];
> +      # THis function is missing in font.c, see font-win32.c

Thanks. Yes, this appears to be a change k2pdfopt made.
