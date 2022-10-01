From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocp-index: 1.3.3 -> 1.3.4
Date: Sat, 01 Oct 2022 12:24:16 +0000
Message-ID: <193898.c1264349716@nixpkgs.nixlore.dev>
In-Reply-To: <193898@nixpkgs.nixlore.dev>
References: <193898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193898#issuecomment-1264349716
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `ocaml-top`; here is a possible patch:

~~~
--- a/pkgs/development/tools/ocaml/ocaml-top/default.nix
+++ b/pkgs/development/tools/ocaml/ocaml-top/default.nix
@@ -4,8 +4,6 @@ with ocamlPackages; buildDunePackage rec {
   pname = "ocaml-top";
   version = "1.2.0-rc";

-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "OCamlPro";
     repo = "ocaml-top";
@@ -15,6 +13,11 @@ with ocamlPackages; buildDunePackage rec {

   buildInputs = [ ncurses ocp-build lablgtk3-sourceview3 ocp-index ];

+  postPatch = ''
+    substituteInPlace src/completion.ml \
+    --replace 'LibIndex.load ' 'LibIndex.load ~qualify:false '
+  '';
+
   configurePhase = ''
     export TERM=xterm
     ocp-build -init
~~~
