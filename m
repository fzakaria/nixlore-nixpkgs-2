From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.ocamlbuild:_0.14.1_=E2=86=92_0.14?= =?utf-8?q?.2?=
Date: Mon, 10 Oct 2022 00:17:30 +0000
Message-ID: <194703.rc990862947@nixpkgs.nixlore.dev>
In-Reply-To: <194703.patch.c29dd019658d@nixpkgs.nixlore.dev>
References: <194703@nixpkgs.nixlore.dev> <194703.patch.c29dd019658d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194703#discussion_r990862947
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uuidm/default.nix b/pkgs/development/ocaml-modules/uuidm/default.nix
> @@ -1,5 +1,8 @@
>  { lib, stdenv, fetchurl, ocaml, findlib, ocamlbuild, topkg, cmdliner }:
>  
> +lib.throwIfNot (lib.versionAtLeast ocaml.version "4.08")
> +  "uuidm is not available for OCaml ${ocaml.version}"
> +

not related to this change but still valid.
```suggestion
lib.throwIf (lib.versionOlder ocaml.version "4.08")
  "uuidm is not available for OCaml ${ocaml.version}"
```
Avoid double negation ?
