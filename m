From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnum4: build html and plain text documentation
Date: Sat, 28 Aug 2021 15:44:01 +0000
Message-ID: <136042.patch.3dd0e7916637@nixpkgs.nixlore.dev>
In-Reply-To: <136042@nixpkgs.nixlore.dev>
References: <136042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136042/commits/3dd0e791663762537faeea32cac9432a486fa27a
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since GNU m4 is bootstrap package, documentation is built in separate
derivation instead of being new output of main derivation.
---
 pkgs/development/tools/misc/gnum4/doc.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  5 +++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/tools/misc/gnum4/doc.nix

diff --git a/pkgs/development/tools/misc/gnum4/doc.nix b/pkgs/development/tools/misc/gnum4/doc.nix
new file mode 100644
index 000000000000..539417a0f7ea
--- /dev/null
+++ b/pkgs/development/tools/misc/gnum4/doc.nix
@@ -0,0 +1,20 @@
+{ stdenv, gnum4, texinfo4 }:
+stdenv.mkDerivation {
+  inherit (gnum4) src version;
+  pname = "gnum4-doc";
+  outputs = [ "out" "html" "txt" ];
+  phases = [ "unpackPhase" "buildPhase" "installPhase" ];
+
+  nativeBuildInputs = [ texinfo4 ];
+
+  buildPhase = ''
+    makeinfo --html --no-split doc/m4.texi
+    makeinfo --plaintext --no-split doc/m4.texi > m4.txt
+  '';
+  installPhase = ''
+    mkdir $out
+    mkdir -p {$txt,$html}/share/doc/m4
+    cp ./m4.html $html/share/doc/m4
+    cp ./m4.txt $txt/share/doc/m4
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9865a76b7b12..29ac91f94a42 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14519,6 +14519,11 @@ with pkgs;
   gnum4 = callPackage ../development/tools/misc/gnum4 { };
   m4 = gnum4;
 
+  # GNU m4 is bootstrap package, so we can't put documentation generation
+  # into the same derivation.
+  gnum4-doc = callPackage ../development/tools/misc/gnum4/doc.nix { };
+  m4-doc = gnum4-doc;
+
   gnumake = callPackage ../development/tools/build-managers/gnumake { };
   gnumake42 = callPackage ../development/tools/build-managers/gnumake/4.2 { };
 
