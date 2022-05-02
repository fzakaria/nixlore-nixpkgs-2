From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages.metacoq: create package
Date: Mon, 02 May 2022 11:43:44 +0000
Message-ID: <162639.rc862777524@nixpkgs.nixlore.dev>
In-Reply-To: <162639.patch.48e6658b94a8@nixpkgs.nixlore.dev>
References: <162639@nixpkgs.nixlore.dev> <162639.patch.48e6658b94a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162639#discussion_r862777524
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/metacoq/default.nix b/pkgs/development/coq-modules/metacoq/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +          echo "install:" >> all/Makefile
> +        '' ;
> +      derivation = mkCoqDerivation ({
> +        inherit version pname defaultVersion release releaseRev repo owner;
> +
> +        extraNativeBuildInputs = [ which ];
> +        mlPlugin = true;
> +        extraBuildInputs = [ equations coq.ocamlPackages.zarith ];

Shouldn’t `equations` be propagated?
