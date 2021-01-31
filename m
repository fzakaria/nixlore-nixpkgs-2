From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.cstruct: 5.0.0 -> 6.0.0
Date: Sun, 31 Jan 2021 16:54:21 +0000
Message-ID: <108492.rc567453335@nixpkgs.nixlore.dev>
In-Reply-To: <108492.patch.8622a791ae4f@nixpkgs.nixlore.dev>
References: <108492@nixpkgs.nixlore.dev> <108492.patch.8622a791ae4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108492#discussion_r567453335
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ptime/default.nix b/pkgs/development/ocaml-modules/ptime/default.nix
> @@ -10,11 +12,12 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ findlib topkg js_of_ocaml ];
> +  buildInputs = [ findlib topkg ]
> +    ++ stdenv.lib.optional jsooSupport js_of_ocaml;
>  
>    propagatedBuildInputs = [ result ];
>  
> -  buildPhase = "${topkg.run} build --with-js_of_ocaml true";
> +  buildPhase = "${topkg.run} build --with-js_of_ocaml ${stdenv.lib.boolToString jsooSupport}";

```suggestion
  buildPhase = "${topkg.run} build --with-js_of_ocaml ${lib.boolToString jsooSupport}";
```
