From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gifski: enable video support
Date: Tue, 20 Jun 2023 16:46:21 +0000
Message-ID: <238759.rc1235535090@nixpkgs.nixlore.dev>
In-Reply-To: <238759.patch.74fd95a6349a@nixpkgs.nixlore.dev>
References: <238759@nixpkgs.nixlore.dev> <238759.patch.74fd95a6349a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238759#discussion_r1235535090
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gifski/default.nix b/pkgs/tools/graphics/gifski/default.nix
> @@ -23,7 +24,11 @@ rustPlatform.buildRustPackage rec {
> [...]
>    };
>  
> -  nativeBuildInputs = lib.optionals stdenv.isLinux [ pkg-config ];
> +  buildInputs = [ ffmpeg ];
> +
> +  nativeBuildInputs = [ rustPlatform.bindgenHook ] ++ lib.optionals stdenv.isLinux [ pkg-config ];
> +
> +  cargoBuildFlags = [ "--features=video" ];

```suggestion
  nativeBuildInputs = [
    pkg-config
    rustPlatform.bindgenHook
  ];

  buildInputs = [
    ffmpeg
  ];

  buildFeatures = [ "video" ];
```
