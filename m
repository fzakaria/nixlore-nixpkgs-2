From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract5: fix darwin compilation
Date: Sun, 14 Aug 2022 10:14:10 +0000
Message-ID: <186611.rc945263837@nixpkgs.nixlore.dev>
In-Reply-To: <186611.patch.195833f20c85@nixpkgs.nixlore.dev>
References: <186611@nixpkgs.nixlore.dev> <186611.patch.195833f20c85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186611#discussion_r945263837
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/tesseract5.nix b/pkgs/applications/graphics/tesseract/tesseract5.nix
> @@ -27,13 +29,17 @@ stdenv.mkDerivation rec {
> [...]
>  
>    meta = {
>      description = "OCR engine";
>      homepage = "https://github.com/tesseract-ocr/tesseract";
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ anselmschueler ];
> -    platforms = with lib.platforms; linux ++ darwin;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

referencing just `darwin` here uses the `pkgs.darwin` instead of the platform.
