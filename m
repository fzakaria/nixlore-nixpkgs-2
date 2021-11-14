From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract4: apply patches to fix build on aarch64-darwin
Date: Sun, 14 Nov 2021 10:09:16 +0000
Message-ID: <145654.rc748831437@nixpkgs.nixlore.dev>
In-Reply-To: <145654.patch.e50c9981d329@nixpkgs.nixlore.dev>
References: <145654@nixpkgs.nixlore.dev> <145654.patch.e50c9981d329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145654#discussion_r748831437
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/tesseract4.nix b/pkgs/applications/graphics/tesseract/tesseract4.nix
> @@ -12,6 +12,17 @@ stdenv.mkDerivation rec {
>      sha256 = "1ca27zbjpx35nxh9fha410z3jskwyj06i5hqiqdc08s2d7kdivwn";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/tesseract-ocr/tesseract/commit/dbc79b09d195490dfa3f7d338eadac07ad6683f7.patch";
> +      sha256 = "sha256-lGlg0etuU4RXfdq1QH2bYObdeGrFHKf9O8zMUAbfNIQ=";
> +    })

This patch is not necessary for tesseract4 to build. Other than that, it works perfectly (with and without this first patch).
