From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-color-emoji: init at unstable-2020-04-13
Date: Thu, 30 Jul 2020 13:40:14 +0000
Message-ID: <94125.rc463003426@nixpkgs.nixlore.dev>
In-Reply-To: <94125.patch.4d4b0163de2f@nixpkgs.nixlore.dev>
References: <94125@nixpkgs.nixlore.dev> <94125.patch.4d4b0163de2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94125#discussion_r463003426
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/apple-color-emoji/default.nix b/pkgs/data/fonts/apple-color-emoji/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = with pkgs; [ which imagemagick optipng zopfli pngquant ]
> +  ++ (with python3Packages; [ python fonttools nototools ]);
> +
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''
> +    install -m444 -Dt $out/share/fonts/apple-color-emoji AppleColorEmoji.ttf

The Makefile has an install method you can reuse, just need to patch the install path.
```suggestion
    substituteInPlace Makefile --replace 'HOME/.local/' 'out/'
```
