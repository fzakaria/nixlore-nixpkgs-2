From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cobalt: fix darwin build
Date: Sat, 10 Jul 2021 00:41:47 +0000
Message-ID: <129758.rc667265565@nixpkgs.nixlore.dev>
In-Reply-To: <129758.patch.ab3fbbd5916f@nixpkgs.nixlore.dev>
References: <129758@nixpkgs.nixlore.dev> <129758.patch.ab3fbbd5916f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129758#discussion_r667265565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cobalt/default.nix b/pkgs/applications/misc/cobalt/default.nix
> @@ -13,10 +13,14 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "27LcoGBI4elt80uQkTwvToOyEmd2+/3ma5Y32OFrJaw=";
>  
> +  buildInputs = lib.optionals stdenv.isDarwin
> +    [ CoreServices ];

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
```
