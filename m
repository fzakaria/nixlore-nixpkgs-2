From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract5: fix darwin compilation
Date: Sun, 21 Aug 2022 01:47:21 +0000
Message-ID: <186611.rc950773218@nixpkgs.nixlore.dev>
In-Reply-To: <186611.rc945263837@nixpkgs.nixlore.dev>
References: <186611@nixpkgs.nixlore.dev> <186611.rc945263837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186611#discussion_r950773218
X-GitHub-Login: SuperSandro2000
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

```suggestion
    platforms = lib.platforms.unix;
```
