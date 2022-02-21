From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Mon, 21 Feb 2022 02:57:51 +0000
Message-ID: <148257.rc810745674@nixpkgs.nixlore.dev>
In-Reply-To: <148257.patch.9a9327973870@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.patch.9a9327973870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r810745674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/filters.nix b/pkgs/misc/cups/filters.nix
> @@ -37,7 +72,8 @@ in stdenv.mkDerivation rec {
>      "--with-test-font-path=${dejavu_fonts}/share/fonts/truetype/DejaVuSans.ttf"
>      "--localstatedir=/var"
>      "--sysconfdir=/etc"
> -  ];
> +  ]
> +  ++ lib.optionals (!withAvahi) [ "--disable-avahi" ];

```suggestion
  ] ++ lib.optionals (!withAvahi) [ "--disable-avahi" ];
```
