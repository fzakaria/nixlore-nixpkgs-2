From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_coq=5F8=5F12:_8.12+=CE=B21_=E2=86=92_8.12.0;_co?= =?utf-8?q?qPackages.equations:_1.2.2_=E2=86=92_1.2.3?=
Date: Fri, 07 Aug 2020 09:07:31 +0000
Message-ID: <94230.rc466918561@nixpkgs.nixlore.dev>
In-Reply-To: <94230.rc464338105@nixpkgs.nixlore.dev>
References: <94230@nixpkgs.nixlore.dev> <94230.rc464338105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94230#discussion_r466918561
X-GitHub-Login: vbgl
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

IIUC, if `ocamlfind` is told not to link a specific library, it tries to resolve it and fails if the library is not there. Therefore, Coq plug-ins that do not use `num` must depend on them so that `ocamlfind` can find out what is the library that should not be linked.

Let’s hide this funny issue under the carpet and have Coq-8.12 propagate `num`. Will Coq get rid of `num` in 8.13?

Thanks Théo for leading this discussion.
