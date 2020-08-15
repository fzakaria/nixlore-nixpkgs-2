From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ocaml spacetime support
Date: Sat, 15 Aug 2020 05:31:35 +0000
Message-ID: <93347.rc470940931@nixpkgs.nixlore.dev>
In-Reply-To: <93347.rc469782638@nixpkgs.nixlore.dev>
References: <93347@nixpkgs.nixlore.dev> <93347.rc469782638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93347#discussion_r470940931
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/camlp4/default.nix b/pkgs/development/tools/ocaml/camlp4/default.nix
> @@ -43,6 +43,10 @@ stdenv.mkDerivation rec {
>    dontAddPrefix = true;
>  
>    preConfigure = ''
> +    # increase stack space for spacetime variant of the compiler
> +    # https://github.com/ocaml/ocaml/issues/7435
> +    ulimit -s unlimited

CI just failed on darwin:

> /nix/store/mmv9acmxa9g4p9fk3ck2kh4hii7ym48f-stdenv-darwin/setup: line 91: ulimit: stack size: cannot modify limit: Operation not permitted
