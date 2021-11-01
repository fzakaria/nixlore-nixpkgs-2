From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildOcaml: rename `name` to `pname`
Date: Mon, 01 Nov 2021 15:13:56 +0000
Message-ID: <143994.rc740291325@nixpkgs.nixlore.dev>
In-Reply-To: <143994.patch.e601787f7ef1@nixpkgs.nixlore.dev>
References: <143994@nixpkgs.nixlore.dev> <143994.patch.e601787f7ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143994#discussion_r740291325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/buildOcamlJane.nix b/pkgs/development/ocaml-modules/janestreet/buildOcamlJane.nix
> @@ -24,6 +24,6 @@ buildOcaml (args // {
>  
>    buildPhase = "OCAML_TOPLEVEL_PATH=`ocamlfind query findlib`/.. make";
>  
> -  installPhase = "opaline -prefix $prefix -libdir $OCAMLFIND_DESTDIR ${name}.install";
> +  installPhase = "opaline -prefix $prefix -libdir $OCAMLFIND_DESTDIR ${pname}.install";

```suggestion
  installPhase = ''
    opaline -prefix $prefix -libdir $OCAMLFIND_DESTDIR ${pname}.install
  '';
```
