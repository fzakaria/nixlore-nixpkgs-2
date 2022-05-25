From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: etc
Date: Wed, 25 May 2022 13:24:48 +0000
Message-ID: <173112.rc881649873@nixpkgs.nixlore.dev>
In-Reply-To: <173112.patch.a02ad76640b3@nixpkgs.nixlore.dev>
References: <173112@nixpkgs.nixlore.dev> <173112.patch.a02ad76640b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173112#discussion_r881649873
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/compcert/default.nix b/pkgs/development/coq-modules/compcert/default.nix
> @@ -26,8 +26,9 @@ let compcert = mkCoqDerivation rec {
>      "3.10".sha256 = "sha256:19rmx8r8v46101ij5myfrz60arqjy7q3ra3fb8mxqqi3c8c4l4j6";
>    };
>  
> +  mlPlugin = true;
>    nativeBuildInputs = [ makeWrapper ];
> -  buildInputs = with ocamlPackages; [ ocaml findlib menhir menhirLib ] ++ [ coq coq2html ];
> +  buildInputs = with coq.ocamlPackages; [ menhir menhirLib ] ++ [ coq2html ];

Why these changes? CompCert is not a plugin for Coq.

Moreover, I want to compile CompCert with OCaml 5.0 even if Coq is stuck with OCaml 3.12.
