From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.digestif:_0.8.0_=E2=86=92_0.9.0?=
Date: Fri, 13 Nov 2020 10:15:38 +0000
Message-ID: <103082.rc522854838@nixpkgs.nixlore.dev>
In-Reply-To: <103082.patch.ac793a05f997@nixpkgs.nixlore.dev>
References: <103082@nixpkgs.nixlore.dev> <103082.patch.ac793a05f997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103082#discussion_r522854838
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/digestif/default.nix b/pkgs/development/ocaml-modules/digestif/default.nix
> @@ -1,27 +1,23 @@
> [...]
> -    sha256 = "0sf7qglcp19dhs65pwrrc7d9v57icf18jsrhpmvwskx8b4dchfiv";
> -  })];
> -
> -  buildInputs = lib.optional doCheck alcotest;
>    propagatedBuildInputs = [ bigarray-compat eqaf stdlib-shims ];
>  
> -  doCheck = true;
> +  checkInputs = [ alcotest ];

`digestif.opam` lists `bos`, `astring`, `fpath`, `rresult` as test dependencies and `findlib` as build dependency. Maybe sensible to add the explicitly instead of relying on propagation?
