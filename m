From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding vscoq language server
Date: Tue, 10 Oct 2023 10:41:27 +0000
Message-ID: <256515.rc1352172567@nixpkgs.nixlore.dev>
In-Reply-To: <256515.rc1337105591@nixpkgs.nixlore.dev>
References: <256515@nixpkgs.nixlore.dev> <256515.rc1337105591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256515#discussion_r1352172567
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/vscoq-language-server/default.nix b/pkgs/development/coq-modules/vscoq-language-server/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  duneVersion = "3";
> +  pname = "vscoq-language-server";
> +  inherit (fetched) version;
> +  src = "${fetched.src}/language-server";
> +  buildInputs =
> +    [ coq bash hostname python3 time dune_3 glib gnome.adwaita-icon-theme
> +      wrapGAppsHook ] ++ (with ocamlPackages;
> +    [ lablgtk3-sourceview3 ocaml yojson zarith findlib ppx_inline_test

```
this derivation will be built:
  /nix/store/n8dxn45rn090z2nl6q07d74i4xx38rxf-ocaml4.14.1-vscoq-language-server-2.0.1+coq8.18.drv
building '/nix/store/n8dxn45rn090z2nl6q07d74i4xx38rxf-ocaml4.14.1-vscoq-language-server-2.0.1+coq8.18.drv'...
unpacking sources
unpacking source archive /nix/store/4c21sx2ny0ii8icn4l1ks3c1h9s3xi9a-source/language-server
source root is language-server
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
File "/nix/store/1rlh1q7g34wp14fffi7v37dx9ir5zmmw-coq-8.18.0/lib/ocaml/4.14.1/site-lib/coq-core/dune-package", line 6614, characters 41-48:
6614 |  (requires coq-core.boot coq-core.vernac findlib)
                                                ^^^^^^^
Error: Library "findlib" not found.
-> required by library "coq-core.sysinit" in
   /nix/store/1rlh1q7g34wp14fffi7v37dx9ir5zmmw-coq-8.18.0/lib/ocaml/4.14.1/site-lib/coq-core/sysinit
-> required by executable vscoqtop in vscoqtop/dune:2
-> required by _build/default/vscoqtop/vscoqtop.exe
-> required by _build/install/default/bin/vscoqtop
-> required by _build/default/vscoq-language-server.install
-> required by alias install
```
