From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: backport binutils-2.41 fix
Date: Thu, 03 Aug 2023 19:30:05 +0000
Message-ID: <246630.rc1283633807@nixpkgs.nixlore.dev>
In-Reply-To: <246630.patch.768372b58e5f@nixpkgs.nixlore.dev>
References: <246630@nixpkgs.nixlore.dev> <246630.patch.768372b58e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246630#discussion_r1283633807
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -359,6 +359,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>          hash = "sha256-FQV9/PiarPXCm45ldtCsxGHjlrriL8DKpn1LaKJ8owI=";
>        }
> +      ++ [{
> +        # Backport fix for binutils-2.41.
> +        name = "binutils-2.41.patch";
> +        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/effadce6c756247ea8bae32dc13bb3e6f464f0eb";
> +        hash = "sha256-vlBUMJ1bORQHRNpuzc5iXsTWwS/CN5BmGIA8g7H7mJE=";
> +      }]

Nit: 
```suggestion
      ++ [ {
        # Backport fix for binutils-2.41.
        name = "binutils-2.41.patch";
        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/effadce6c756247ea8bae32dc13bb3e6f464f0eb";
        hash = "sha256-vlBUMJ1bORQHRNpuzc5iXsTWwS/CN5BmGIA8g7H7mJE=";
      } ]
```
