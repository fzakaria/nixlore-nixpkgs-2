From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cherrytree: 0.39.4 -> 0.99.37
Date: Mon, 14 Jun 2021 01:44:23 +0000
Message-ID: <126490.rc650609737@nixpkgs.nixlore.dev>
In-Reply-To: <126490.patch.967beef69ff0@nixpkgs.nixlore.dev>
References: <126490@nixpkgs.nixlore.dev> <126490.patch.967beef69ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126490#discussion_r650609737
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gspell/default.nix b/pkgs/development/libraries/gspell/default.nix
> @@ -23,18 +26,24 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    buildInputs = [
>      glib
>      gtk3
>      icu
> -  ];
> +  ] ++ lib.optional stdenv.hostPlatform.isDarwin gtk-mac-integration;

```suggestion
  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
    gtk-mac-integration
  ];
```
