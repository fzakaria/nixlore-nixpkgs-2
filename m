From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cudf: init 0.9
Date: Thu, 10 Jun 2021 20:27:43 +0000
Message-ID: <126483.rc649504292@nixpkgs.nixlore.dev>
In-Reply-To: <126483.rc649481095@nixpkgs.nixlore.dev>
References: <126483@nixpkgs.nixlore.dev> <126483.rc649481095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126483#discussion_r649504292
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cudf/default.nix b/pkgs/development/ocaml-modules/cudf/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  doCheck = true;
> +
> +  installPhase = ''
> +    runHook preInstallPhase
> +    mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib/cudf
> +    make install BINDIR=$out
> +    runHook postInstallPhase
> +  '';

`BINDIR` is defined on [Makefile](https://scm.gforge.inria.fr/anonscm/gitweb?p=cudf/cudf.git;a=blob;f=Makefile;h=edf24c44cabd9de3f501cf4b96fca8f1c61efeb6;hb=HEAD#l92). 

It outputs binaries to root of `$out`, and libraries to `$out/lib/ocaml/${ocaml.version}/site-lib/cudf`. If I don't create the folder, it errors as:
 > ocamlfind: Bad configuration: Cannot mkdir /nix/store/3i6z3lwr9nacz37nrmi3xj4r3598wbq3-ocaml4.12.0-cudf-0.9/lib/ocaml/4.12.0/site-lib/cudf because a path component does not exist or is not a directory

Regarding the binaries (cudf-check, cudf-parse-822) I'm now moving them to `$out/bin`.

I understand you don't want me to overwrite the installPhase, but I could not make it work without doing so.
