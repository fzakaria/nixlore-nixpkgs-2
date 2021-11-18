From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rtoml: fix build on darwin
Date: Thu, 18 Nov 2021 18:26:22 +0000
Message-ID: <146518.rc752513350@nixpkgs.nixlore.dev>
In-Reply-To: <146518.patch.5a56e02125ec@nixpkgs.nixlore.dev>
References: <146518@nixpkgs.nixlore.dev> <146518.patch.5a56e02125ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146518#discussion_r752513350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtoml/default.nix b/pkgs/development/python-modules/rtoml/default.nix
> @@ -32,6 +34,8 @@ buildPythonPackage rec {
>      cargoSetupHook
>    ];
>  
> +  buildInputs = lib.optional stdenv.isDarwin libiconv;

We also can add this uncondtional.
