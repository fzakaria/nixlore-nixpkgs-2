From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 19:59:41 +0000
Message-ID: <213222.rc1091082999@nixpkgs.nixlore.dev>
In-Reply-To: <213222.rc1090098363@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.rc1090098363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1091082999
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sail/default.nix b/pkgs/development/ocaml-modules/sail/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    dune runtest ''${enableParallelBuild:+-j $NIX_BUILD_CORES}
> +    runHook postCheck
> +  '';
> +  installPhase = ''
> +    runHook preInstall
> +    dune install --prefix $out --libdir $OCAMLFIND_DESTDIR
> +    runHook postInstall
> +  '';

`buildDunePackage` only builds a single package from a source tree, `sail` has multiple packages in the same source tree
