From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cudf: init 0.9
Date: Thu, 10 Jun 2021 21:10:19 +0000
Message-ID: <126483.rc649534683@nixpkgs.nixlore.dev>
In-Reply-To: <126483.patch.0faacd0fcf54@nixpkgs.nixlore.dev>
References: <126483@nixpkgs.nixlore.dev> <126483.patch.0faacd0fcf54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126483#discussion_r649534683
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cudf/default.nix b/pkgs/development/ocaml-modules/cudf/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstallPhase
> +    mkdir -p $out/{bin/,lib/ocaml/${ocaml.version}/site-lib/cudf}
> +    make install BINDIR=$out
> +    mv $out/{cudf-check,cudf-parse-822} $out/bin/
> +    runHook postInstallPhase
> +  '';

```suggestion
  preInstall = "mkdir -p $OCAMLFIND_DESTDIR";
  installFlags = "BINDIR=$(out)/bin";
```
