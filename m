From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract5: fix darwin compilation
Date: Sun, 21 Aug 2022 01:46:49 +0000
Message-ID: <186611.rc950773172@nixpkgs.nixlore.dev>
In-Reply-To: <186611.patch.195833f20c85@nixpkgs.nixlore.dev>
References: <186611@nixpkgs.nixlore.dev> <186611.patch.195833f20c85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186611#discussion_r950773172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/tesseract5.nix b/pkgs/applications/graphics/tesseract/tesseract5.nix
> @@ -27,13 +29,17 @@ stdenv.mkDerivation rec {
>      icu
>      pango
>      opencl-headers
> -  ];
> +  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
```
