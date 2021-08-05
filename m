From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ccextractor: enable ocr and hardsub support
Date: Thu, 05 Aug 2021 07:46:21 +0000
Message-ID: <131849.rc683211340@nixpkgs.nixlore.dev>
In-Reply-To: <131849.patch.1f7e5632bd22@nixpkgs.nixlore.dev>
References: <131849@nixpkgs.nixlore.dev> <131849.patch.1f7e5632bd22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131849#discussion_r683211340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ccextractor/default.nix b/pkgs/applications/video/ccextractor/default.nix
> @@ -15,11 +25,21 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ glew glfw3 leptonica tesseract3 zlib ] ++ lib.optional (!stdenv.isLinux) libiconv;
> +  buildInputs = [ zlib ]
> +    ++ lib.optional (!stdenv.isLinux) libiconv
> +    ++ lib.optionals enableOcr [ leptonica tesseract4 ffmpeg ];
>  
> -  meta = {
> +
> +  cmakeFlags = lib.optionals enableOcr [ "-DWITH_OCR=on" "-DWITH_HARDSUBX=on" ];

```suggestion
  cmakeFlags = lib.optionals enableOcr [ "-DWITH_OCR=on" "-DWITH_HARDSUBX=on" ];
```
