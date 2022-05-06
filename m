From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.1.0 -> 1.1.1
Date: Fri, 06 May 2022 13:49:12 +0000
Message-ID: <171019.rc866848554@nixpkgs.nixlore.dev>
In-Reply-To: <171019.rc862375191@nixpkgs.nixlore.dev>
References: <171019@nixpkgs.nixlore.dev> <171019.rc862375191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171019#discussion_r866848554
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
> @@ -1,21 +1,41 @@
> [...]
> +    findlib
> +    menhir
> +    ocaml_pcre
> +    parmap
> +    stdcompat
> +    python3
> +    ncurses
> +    pkg-config

Looking at https://github.com/coccinelle/coccinelle/blob/master/coccinelle.opam, I would go with something like:

```patch
diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
index 4ea90873379..2b0350c4418 100644
--- a/pkgs/development/tools/misc/coccinelle/default.nix
+++ b/pkgs/development/tools/misc/coccinelle/default.nix
@@ -23,23 +23,26 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = with ocamlPackages; [
     autoreconfHook
-    ncurses
     pkg-config
-    stdcompat
     findlib
     ocaml
-    ocaml_pcre
     menhir
-    parmap
   ];
 
   buildInputs = with ocamlPackages; [
-    pcre
-    python3
     ocaml
-    findlib
+    ocaml_pcre
+    parmap
+    pyml
+    python3
+    stdcompat
   ];
 
+  postPatch = ''
+    # Ensure dependencies from Nixpkgs are picked up.
+    rm -r bundles/
+  '';
+
   meta = {
     description = "Program to apply semantic patches to C code";
     longDescription = ''
```

Also we should drop the bundles directory to ensure packages from Nixpkgs are used: https://github.com/coccinelle/coccinelle/tree/master/bundles
And ncurses look like they were only needed by python in the past.
