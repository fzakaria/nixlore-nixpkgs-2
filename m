From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Wed, 29 Sep 2021 02:16:03 +0000
Message-ID: <137939.rc718096607@nixpkgs.nixlore.dev>
In-Reply-To: <137939.patch.462b1e4473d3@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.patch.462b1e4473d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r718096607
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -95,7 +120,8 @@ in stdenv.mkDerivation rec {
>      "--use-sasl-client"
>      "--disable-warnings-as-errors"
>      "VARIANT_DIR=nixos" # Needed so we don't produce argument lists that are too long for gcc / ld
> -  ] ++ map (lib: "--use-system-${lib}") system-libraries;
> +  ] ++ lib.optionals (versionAtLeast version "4.4") [ "--link-model=static" ]

Why using static here?
