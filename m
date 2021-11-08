From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nassl: improve overridden openssl versions
Date: Mon, 08 Nov 2021 14:15:52 +0000
Message-ID: <144939.rc744763923@nixpkgs.nixlore.dev>
In-Reply-To: <144939.rc744187284@nixpkgs.nixlore.dev>
References: <144939@nixpkgs.nixlore.dev> <144939.rc744187284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144939#discussion_r744763923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nassl/default.nix b/pkgs/development/python-modules/nassl/default.nix
> @@ -36,7 +37,7 @@ let
>      "enable-mdc2"
>      "-fPIC"
>    ];
> -  opensslStatic = (openssl.override nasslOpensslArgs).overrideAttrs (
> +  opensslStatic = (openssl_1_1.override nasslOpensslArgs).overrideAttrs (
>      oldAttrs: rec {
>        name = "openssl-${version}";

This is done at multiple places wrong. I think this should change internally because it is very unintuitive.
