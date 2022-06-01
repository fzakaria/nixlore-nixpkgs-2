From: "yuri-potatoq" <yuri-potatoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlformat: 0.21.0 -> 0.22.4
Date: Wed, 01 Jun 2022 19:45:40 +0000
Message-ID: <175670.rc887238853@nixpkgs.nixlore.dev>
In-Reply-To: <175670.rc887197766@nixpkgs.nixlore.dev>
References: <175670@nixpkgs.nixlore.dev> <175670.rc887197766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175670#discussion_r887238853
X-GitHub-Login: yuri-potatoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlformat/generic.nix b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
> @@ -57,120 +37,27 @@ buildDunePackage {
> [...]
> +  ++ lib.optionals (lib.versionAtLeast version "0.20.0") [ ocaml-version either ]
> +  ++ (if lib.versionAtLeast version "0.21.0"
> +      then [ cmdliner_1_1 odoc-parser ]
> +      else [
> +        cmdliner_1_0
> +        (odoc-parser.override { version = "0.9.0"; })
> +      ])
> +  ++ lib.optionals (lib.versionAtLeast version "0.22.4") [ csexp ];

applied
