From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20211018 -> 20220223
Date: Thu, 24 Mar 2022 15:20:57 +0000
Message-ID: <165216.c1077747874@nixpkgs.nixlore.dev>
In-Reply-To: <165216@nixpkgs.nixlore.dev>
References: <165216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165216#issuecomment-1077747874
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build sandbox does not have `/usr/bin/env` or `python3`, you need to patch the script:

```patch
diff --git a/pkgs/data/themes/arc/default.nix b/pkgs/data/themes/arc/default.nix
index ae3c333ab27..78c1bb2cfef 100644
--- a/pkgs/data/themes/arc/default.nix
+++ b/pkgs/data/themes/arc/default.nix
@@ -3,6 +3,7 @@
 , sassc
 , meson
 , ninja
+, python3
 , pkg-config
 , gtk3
 , glib
@@ -34,6 +35,7 @@ stdenv.mkDerivation rec {
     inkscape
     gtk3
     glib # for glib-compile-resources
+    python3
   ];
 
   propagatedUserEnvPkgs = [
@@ -41,6 +43,10 @@ stdenv.mkDerivation rec {
     gtk-engine-murrine
   ];
 
+  postPatch = ''
+    patchShebangs meson/install-file.py
+  '';
+
   preBuild = ''
     # Shut up inkscape's warnings about creating profile directory
     export HOME="$NIX_BUILD_ROOT"
```
