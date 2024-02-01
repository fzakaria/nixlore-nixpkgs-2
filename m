From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding vscoq language server
Date: Thu, 01 Feb 2024 08:21:32 +0000
Message-ID: <256515.rc1473985746@nixpkgs.nixlore.dev>
In-Reply-To: <256515.rc1473785653@nixpkgs.nixlore.dev>
References: <256515@nixpkgs.nixlore.dev> <256515.rc1473785653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256515#discussion_r1473985746
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/vscoq-language-server/default.nix b/pkgs/development/coq-modules/vscoq-language-server/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +in
> +ocamlPackages.buildDunePackage {
> +  pname = "vscoq-language-server";
> +  inherit (fetched) version;
> +  src = "${fetched.src}/language-server";
> +  buildInputs =
> +    [ coq glib gnome.adwaita-icon-theme wrapGAppsHook ] ++
> +    (with coq.ocamlPackages; [ findlib

@vbgl indeed I can remove `coq.` (since I remapped `ocamlPackages` in the begining)
However, `findlib` being (by default as you expected) in `nativeBuildInputs` does not suffice, and I do not understand why :thinking: 
```
File "/nix/store/wx660wwhvgmrxrc88c6g2p31x3wixxj2-coq-8.18.0/lib/ocaml/4.14.1/site-lib/coq-core/dune-package", line 6614, characters 41-48:
6614 |  (requires coq-core.boot coq-core.vernac findlib)
                                                ^^^^^^^
Error: Library "findlib" not found.
-> required by library "coq-core.sysinit" in
   /nix/store/wx660wwhvgmrxrc88c6g2p31x3wixxj2-coq-8.18.0/lib/ocaml/4.14.1/site-lib/coq-core/sysinit
-> required by executable vscoqtop in vscoqtop/dune:2
-> required by _build/default/vscoqtop/vscoqtop.exe
-> required by _build/install/default/bin/vscoqtop
-> required by _build/default/vscoq-language-server.install
-> required by alias install
```
