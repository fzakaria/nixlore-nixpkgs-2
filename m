From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting "documentation.enable = false" doesn't get rid of asciidoctor dependency
Date: Thu, 22 Jul 2021 22:01:48 +0000
Message-ID: <109765.c885263550@nixpkgs.nixlore.dev>
In-Reply-To: <109765@nixpkgs.nixlore.dev>
References: <109765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109765#issuecomment-885263550
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one way would be to not build the docs
```diff
diff --git a/pkgs/development/libraries/libndctl/default.nix b/pkgs/development/libraries/libndctl/default.nix
index 6e82191e755..33ea81d90b1 100644
--- a/pkgs/development/libraries/libndctl/default.nix
+++ b/pkgs/development/libraries/libndctl/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, autoreconfHook
-, asciidoc, pkg-config, xmlto, docbook_xsl, docbook_xml_dtd_45, libxslt
+, pkg-config
 , json_c, kmod, which, util-linux, udev, keyutils
 }:
 
@@ -14,24 +14,29 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-osux3DiKRh8ftHwyfFI+WSFx20+yJsg1nVx5nuoKJu4=";
   };
 
-  outputs = [ "out" "lib" "man" "dev" ];
+  outputs = [ "out" "lib" "dev" ];
 
-  nativeBuildInputs =
-    [ autoreconfHook asciidoc pkg-config xmlto docbook_xml_dtd_45 docbook_xsl libxslt
-      which
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    which
     ];
 
-  buildInputs =
-    [ json_c kmod util-linux udev keyutils
-    ];
+    buildInputs = [
+      json_c
+      kmod
+      util-linux
+      udev
+      keyutils
+  ];
 
-  configureFlags =
-    [ "--without-bash"
+  configureFlags = [
+      "--without-bash"
       "--without-systemd"
-      "--disable-asciidoctor" # depends on ruby 2.7, use asciidoc instead
-    ];
+      "--disable-docs"
+  ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs test
 
     substituteInPlace git-version --replace /bin/bash ${stdenv.shell}
```

or use conditionals
https://github.com/Artturin/nixpkgs/commits/libndctl-doc-output 
(not ready yet need to fix the lib.optionalS)
