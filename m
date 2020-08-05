From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_coq=5F8=5F12:_8.12+=CE=B21_=E2=86=92_8.12.0;_co?= =?utf-8?q?qPackages.equations:_1.2.2_=E2=86=92_1.2.3?=
Date: Wed, 05 Aug 2020 14:48:07 +0000
Message-ID: <94230.rc465783035@nixpkgs.nixlore.dev>
In-Reply-To: <94230.rc464338105@nixpkgs.nixlore.dev>
References: <94230@nixpkgs.nixlore.dev> <94230.rc464338105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94230#discussion_r465783035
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

Have you seen the discussion about this issue in coq/coq#12604? Do you think we should propagate the dependency on `num` and be done with it? Do you understand why this PR had this effect? Enrico was puzzled by it.
