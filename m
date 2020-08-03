From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_coq=5F8=5F12:_8.12+=CE=B21_=E2=86=92_8.12.0;_co?= =?utf-8?q?qPackages.equations:_1.2.2_=E2=86=92_1.2.3?=
Date: Mon, 03 Aug 2020 10:49:47 +0000
Message-ID: <94230.rc464338105@nixpkgs.nixlore.dev>
In-Reply-To: <94230.patch.2f74a4cabe86@nixpkgs.nixlore.dev>
References: <94230@nixpkgs.nixlore.dev> <94230.patch.2f74a4cabe86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94230#discussion_r464338105
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/equations/default.nix b/pkgs/development/coq-modules/equations/default.nix
> @@ -59,7 +59,9 @@ stdenv.mkDerivation rec {
>      sha256 = param.sha256;
>    };
>  
> -  buildInputs = with coq.ocamlPackages; [ ocaml camlp5 findlib coq ];
> +  buildInputs = with coq.ocamlPackages; [ ocaml camlp5 findlib coq ]
> +  ++ stdenv.lib.optional (stdenv.lib.versionAtLeast coq.coq-version "8.12") num

Can you explain what changed that necessitates this starting with 8.12? I've also observed this failure in aac-tactics (cf. coq-community/aac-tactics#61) but it left me puzzled regarding its origin. Note that this fix is not sufficient, you need the same for Bignums (cf. the failing checks).
