From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.tezos-*: 8.3 -> 10.2
Date: Fri, 08 Oct 2021 20:42:37 +0000
Message-ID: <134424.rc725290219@nixpkgs.nixlore.dev>
In-Reply-To: <134424.patch.e19688a5a068@nixpkgs.nixlore.dev>
References: <134424@nixpkgs.nixlore.dev> <134424.patch.e19688a5a068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134424#discussion_r725290219
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pyml/default.nix b/pkgs/development/ocaml-modules/pyml/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildPhase = ''
> +    make all pymltop pymlutop PREFIX=$out
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $OCAMLFIND_DESTDIR
> +    make install PREFIX=$out

```suggestion
    runHook preInstall
    mkdir -p $out/bin
    mkdir -p $OCAMLFIND_DESTDIR/stublibs
    make install PREFIX=$out
    runHook postInstall
```
