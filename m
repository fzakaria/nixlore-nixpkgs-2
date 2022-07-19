From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Upgrade ocamlPackages.odoc-parser and ocamlformat
Date: Tue, 19 Jul 2022 09:20:02 +0000
Message-ID: <182070.rc924265479@nixpkgs.nixlore.dev>
In-Reply-To: <182070.patch.aaf2ef03d0bf@nixpkgs.nixlore.dev>
References: <182070@nixpkgs.nixlore.dev> <182070.patch.aaf2ef03d0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182070#discussion_r924265479
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlformat/generic.nix b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
> @@ -48,8 +49,10 @@ buildDunePackage {
>      uutf
>    ]
>    ++ lib.optionals (lib.versionAtLeast version "0.20.0") [ ocaml-version either ]
> -  ++ (if lib.versionAtLeast version "0.20.1"
> +  ++ (if lib.versionAtLeast version "0.24.0"
>        then [ odoc-parser ]
> +      else if lib.versionAtLeast version "0.20.1"
> +      then [ (odoc-parser.override { version = "1.0.1"; }) ]

This was implicitly `1.0.0` before. With this change, versions `0.20.1` to `0.23.0` are different outputs.

Version 1.0.1 adds compatibility with OCaml 5.0, so I thought it might be a good idea to put it here.
