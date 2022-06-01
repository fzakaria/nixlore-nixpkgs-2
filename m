From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlformat: 0.21.0 -> 0.22.4
Date: Wed, 01 Jun 2022 18:54:29 +0000
Message-ID: <175670.rc887197766@nixpkgs.nixlore.dev>
In-Reply-To: <175670.patch.31194524277d@nixpkgs.nixlore.dev>
References: <175670@nixpkgs.nixlore.dev> <175670.patch.31194524277d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175670#discussion_r887197766
X-GitHub-Login: ratsclub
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

`0.20.1` introduced `odoc-parser 1.0.0`. This should fix it.

```suggestion
  ++ lib.optionals (lib.versionAtLeast version "0.20.0") [ ocaml-version either ]
  ++ (if lib.versionAtLeast version "0.20.1"
      then [ odoc-parser ] 
      else [ (odoc-parser.override { version = "0.9.0"; }) ])
  ++ (if lib.versionAtLeast version "0.21.0"
      then [ cmdliner_1_1 ]
      else [ cmdliner_1_0 ])
  ++ lib.optionals (lib.versionAtLeast version "0.22.4") [ csexp ];
```
