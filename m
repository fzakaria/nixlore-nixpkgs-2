From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various cross improvements
Date: Thu, 21 Oct 2021 13:38:08 +0000
Message-ID: <142415.rc733686930@nixpkgs.nixlore.dev>
In-Reply-To: <142415.patch.e937fd52690d@nixpkgs.nixlore.dev>
References: <142415@nixpkgs.nixlore.dev> <142415.patch.e937fd52690d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142415#discussion_r733686930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/m17n-lib/otf.nix b/pkgs/tools/inputmethods/m17n-lib/otf.nix
> @@ -8,6 +8,17 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://salsa.debian.org/debian/libotf/-/raw/1be04cedf887720eb8f5efb3594dc2cefd96b1f1/debian/patches/0002-use-pkg-config-not-freetype-config.patch";
> +      sha256 = "sha256-VV9iGoNWIEie6UiLLTJBD+zxpvj0acgqkcBeAN1V6Kc=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform)
> +    [ pkg-config autoreconfHook  ];

```suggestion
  nativeBuildInputs = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ pkg-config autoreconfHook  ];
```
