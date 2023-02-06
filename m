From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ghidra.patches.flatlaf-dark-theme: init DISABLED just a demo
Date: Mon, 06 Feb 2023 17:39:27 +0000
Message-ID: <214970.patch.458e334f53f6@nixpkgs.nixlore.dev>
In-Reply-To: <214970@nixpkgs.nixlore.dev>
References: <214970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214970/commits/458e334f53f699901c64c913825d0373e7a6fdd9
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/build.nix          |  2 +
 .../patches/flatlaf-dark-theme/default.nix    | 54 +++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/tools/security/ghidra/patches/flatlaf-dark-theme/default.nix

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index a39567831b75..438ba85d8b90 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -277,6 +277,8 @@ stdenv.mkDerivation rec {
     };
     patches = {
       scale-by-2 = callPackage ./patches/scale-by-2 { };
+      # patch is broken, just a demo how to add files
+      #flatlaf-dark-theme = callPackage ./patches/flatlaf-dark-theme { };
     };
   };
 
diff --git a/pkgs/tools/security/ghidra/patches/flatlaf-dark-theme/default.nix b/pkgs/tools/security/ghidra/patches/flatlaf-dark-theme/default.nix
new file mode 100644
index 000000000000..f298752a872e
--- /dev/null
+++ b/pkgs/tools/security/ghidra/patches/flatlaf-dark-theme/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, stdenv
+, fetchMavenArtifact
+, ghidra
+}:
+
+# based on https://github.com/zackelia/ghidra-dark
+stdenv.mkDerivation rec {
+  pname = "ghidra-patch-flatlaf-dark-theme";
+  version = "3.0";
+  src = fetchMavenArtifact {
+    artifactId = "flatlaf";
+    groupId = "com.formdev";
+    sha256 = "sha256-lpsnqmEscOy4VmTlXYxfdnimGI+dt8UUKoH25HXhmGc=";
+    inherit version;
+  };
+  buildPhase = ''
+    d=lib/ghidra/Ghidra
+    mkdir -p $out/$d
+    cd $out/$d
+    mkdir patch
+    ln -s ${src}/share/java/flatlaf-*.jar patch
+  '';
+  dontInstall = true;
+  passthru = {
+    postPatch = ''
+      replaceSymlinkWithFile() {
+        if [ -L "$1" ]; then
+          cp --remove-destination "$(readlink "$1")" "$1"
+        fi
+      }
+
+      d=lib/ghidra/support
+      cd $out/$d
+      f=launch.properties
+      s='VMARGS=-Dswing.systemlaf=com.formdev.flatlaf.FlatDarkLaf'
+      if ! grep -q -x -F "$s" $f; then
+        replaceSymlinkWithFile $f
+        chmod +w $f
+        printf "%s\n" "$s" >> $f
+      fi
+    '';
+  };
+  meta = with lib; {
+    description = "Flat themes for Java Swing desktop applications";
+    longDescription = ''
+      FlatLaf comes with Light, Dark, IntelliJ and Darcula themes,
+      scales on HiDPI displays and runs on Java 8 or newer.
+    '';
+    homepage = "https://github.com/JFormDesigner/FlatLaf";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
