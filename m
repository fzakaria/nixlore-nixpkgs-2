From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: init diet, irmin-chunk, mirage-block-combinators, mirage-block-ramdisk, mirage-block-unix, wodan
Date: Mon, 28 Dec 2020 16:15:07 +0000
Message-ID: <107667.rc549402761@nixpkgs.nixlore.dev>
In-Reply-To: <107667@nixpkgs.nixlore.dev>
References: <107667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107667#discussion_r549402761
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/irmin/chunk.nix b/pkgs/development/ocaml-modules/irmin/chunk.nix
> @@ -0,0 +1,18 @@
> +{ lib, buildDunePackage, io-page-unix, irmin, irmin-mem, irmin-test }:
> +
> +buildDunePackage rec {
> +
> +  pname = "irmin-chunk";
> +  inherit (irmin) version src useDune2;
> +
> +  propagatedBuildInputs = [ io-page-unix irmin ];

Is `io-page-unix` really needed?
