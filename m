From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.6.0 -> 3.8.0
Date: Wed, 27 Jan 2021 16:57:56 +0000
Message-ID: <110652.rc565474230@nixpkgs.nixlore.dev>
In-Reply-To: <110652.patch.c841fa4908cb@nixpkgs.nixlore.dev>
References: <110652@nixpkgs.nixlore.dev> <110652.patch.c841fa4908cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110652#discussion_r565474230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -76,20 +79,23 @@ in stdenv.mkDerivation rec {
> [...]
>    ];
> -  buildInputs = [ libsecret xorg.libX11 xorg.libxkbfile ];
> +  buildInputs = lib.optionals (!stdenv.isDarwin) [ libsecret ]
> +    ++ (with xorg; [ libX11 libxkbfile ])
> +    ++ lib.optionals stdenv.isDarwin [
> +      AppKit Cocoa Security cctools
> +    ]
> +    ;

```suggestion
    ];
```
