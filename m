From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pbkdf: 1.1.0 -> 1.2.0
Date: Fri, 08 Jul 2022 17:01:29 +0000
Message-ID: <180725.rc916996253@nixpkgs.nixlore.dev>
In-Reply-To: <180725.patch.f8f1501120ee@nixpkgs.nixlore.dev>
References: <180725@nixpkgs.nixlore.dev> <180725.patch.f8f1501120ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180725#discussion_r916996253
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pbkdf/default.nix b/pkgs/development/ocaml-modules/pbkdf/default.nix
> @@ -12,12 +12,13 @@ buildDunePackage rec {
> [...]
> +    repo = "ocaml-${pname}";
>      rev = version;
>      sha256 = "sha256-dGi4Vw+7VBpK/NpJ6zdpogm+E6G/oJovXCksJBSmqjI=";
>    };
>  
> -  propagatedBuildInputs = [ cstruct mirage-crypto ];
> +  propagatedBuildInputs = [ mirage-crypto ];
> +  buildInputs = [ cstruct ];

This change looks wrong (and the commit message also).
