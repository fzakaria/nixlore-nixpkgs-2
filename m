From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gsl: fix building on darwin
Date: Thu, 05 Nov 2020 07:25:57 +0000
Message-ID: <102814.rc517838733@nixpkgs.nixlore.dev>
In-Reply-To: <102814.patch.9f9176d321cc@nixpkgs.nixlore.dev>
References: <102814@nixpkgs.nixlore.dev> <102814.patch.9f9176d321cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102814#discussion_r517838733
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gsl/default.nix b/pkgs/development/ocaml-modules/gsl/default.nix
> @@ -14,11 +12,12 @@ buildDunePackage rec {
>    };
>  
>    buildInputs = [ dune-configurator gsl pkg-config ];
> +  propagatedBuildInputs = stdenv.lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Accelerate ];

You can use `lib.optional` when there is only a single element in the list.
