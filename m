From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ocaml spacetime support
Date: Thu, 13 Aug 2020 08:26:09 +0000
Message-ID: <93347.rc469782638@nixpkgs.nixlore.dev>
In-Reply-To: <93347.patch.3ede6200428d@nixpkgs.nixlore.dev>
References: <93347@nixpkgs.nixlore.dev> <93347.patch.3ede6200428d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93347#discussion_r469782638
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

Does this work on all platforms?

Could this change be made only when “spacetime” support is enabled? (To this end, it might be useful to inherit `spaceTimeSupport` in the `passthru` attribute of the `ocaml` derivation.)
