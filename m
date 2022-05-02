From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages.metacoq: create package
Date: Mon, 02 May 2022 12:47:17 +0000
Message-ID: <162639.rc862814422@nixpkgs.nixlore.dev>
In-Reply-To: <162639.rc862777524@nixpkgs.nixlore.dev>
References: <162639@nixpkgs.nixlore.dev> <162639.rc862777524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162639#discussion_r862814422
X-GitHub-Login: Zimmi48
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

Since `Require` are transitive in Coq, it is indeed likely that any attempt to require a file from MetaCoq which requires a file from Equations will fail if Equations is not installed.

(That's why the example in the [doc](https://nixos.org/manual/nixpkgs/unstable/#sec-language-coq) uses `propagatedBuildInputs` for any Coq dependency.)
