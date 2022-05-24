From: "Anatolii Popov" <anatolii.popov@aiven.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oraclejdk17: init at 17.0.3.1
Date: Tue, 24 May 2022 13:16:16 +0000
Message-ID: <174272.patch.9afa9bed861e@nixpkgs.nixlore.dev>
In-Reply-To: <174272@nixpkgs.nixlore.dev>
References: <174272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174272/commits/9afa9bed861e527943c204c3634d8dc49a331fda
X-GitHub-Login: AnatolyPopov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/oraclejdk/jdk17-linux.nix       | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/compilers/oraclejdk/jdk17-linux.nix

diff --git a/pkgs/development/compilers/oraclejdk/jdk17-linux.nix b/pkgs/development/compilers/oraclejdk/jdk17-linux.nix
new file mode 100644
index 000000000000..40c94a582147
--- /dev/null
+++ b/pkgs/development/compilers/oraclejdk/jdk17-linux.nix
@@ -0,0 +1,54 @@
+{ lib, stdenv
+, requireFile
+, xorg
+, zlib
+, freetype
+, alsa-lib
+, setJavaClassPath
+}:
+
+let result = stdenv.mkDerivation rec {
+  pname = "oraclejdk";
+  version = "17.0.3.1";
+
+  src = requireFile {
+    name = "jdk-${version}_linux-x64_bin.tar.gz";
+    url = "https://www.oracle.com/java/technologies/downloads/#java17";
+    sha256 = "1lwwksdpqw4j45mlp8s745y69cy6ndx20bwycni83yr1v96z9my5";
+  };
+
+  installPhase = ''
+    mv ../$sourceRoot $out
+
+    mkdir -p $out/nix-support
+    printWords ${setJavaClassPath} > $out/nix-support/propagated-build-inputs
+
+    # Set JAVA_HOME automatically.
+    cat <<EOF >> $out/nix-support/setup-hook
+    if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
+    EOF
+  '';
+
+  postFixup = ''
+    rpath="$out/lib/jli:$out/lib/server:$out/lib:${lib.strings.makeLibraryPath [ stdenv.cc.cc zlib xorg.libX11 xorg.libXext xorg.libXtst xorg.libXi xorg.libXrender freetype alsa-lib]}"
+
+    for f in $(find $out -name "*.so") $(find $out -type f -perm -0100); do
+      patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$f" || true
+      patchelf --set-rpath   "$rpath"                                    "$f" || true
+    done
+
+    for f in $(find $out -name "*.so") $(find $out -type f -perm -0100); do
+      if ldd "$f" | fgrep 'not found'; then echo "in file $f"; fi
+    done
+  '';
+
+  passthru.jre = result;
+  passthru.home = result;
+
+  dontStrip = true; # See: https://github.com/NixOS/patchelf/issues/10
+
+  meta = with lib; {
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+  };
+}; in result
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eff99d8a45ee..b56eec15a10a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13233,6 +13233,8 @@ with pkgs;
 
   oraclejdk14 = callPackage ../development/compilers/oraclejdk/jdk14-linux.nix { };
 
+  oraclejdk17 = callPackage ../development/compilers/oraclejdk/jdk17-linux.nix { };
+
   jasmin = callPackage ../development/compilers/jasmin { };
 
   java-service-wrapper = callPackage ../tools/system/java-service-wrapper {
