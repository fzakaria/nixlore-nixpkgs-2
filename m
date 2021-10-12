From: "Gabriel Lievano" <gl@gabriellievano.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swift-format: init at 0.50400.0
Date: Tue, 12 Oct 2021 22:22:21 +0000
Message-ID: <141422.patch.bfeea69484ea@nixpkgs.nixlore.dev>
In-Reply-To: <141422@nixpkgs.nixlore.dev>
References: <141422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141422/commits/bfeea69484ea00762366e0cd51b4b7cfcea1b60f
X-GitHub-Login: rgnns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/swift-format/default.nix            | 82 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/tools/swift-format/default.nix

diff --git a/pkgs/development/tools/swift-format/default.nix b/pkgs/development/tools/swift-format/default.nix
new file mode 100644
index 000000000000..500c0e25bc9f
--- /dev/null
+++ b/pkgs/development/tools/swift-format/default.nix
@@ -0,0 +1,82 @@
+{ stdenv, lib, fetchFromGitHub }:
+
+# This derivation is impure: it relies on Xcode's version of Swift to
+# be installed in its expected place.
+
+let version = "5.4";
+    swiftFormatVersion = "0.50400.0";
+    sources = {
+      format = fetchFromGitHub {
+        owner = "apple";
+        repo = "swift-format";
+        rev = "0.50400.0";
+        sha256 = "0skmmggsh31f3rnqcrx43178bc7scrjihibnwn68axagasgbqn4k";
+      };
+      argumentParser = fetchFromGitHub {
+        owner = "apple";
+        repo = "swift-argument-parser";
+        rev = "1.0.1";
+        name = "swift-argument-parser-1.0.1";
+        sha256 = "070gip241dgn3d0nxgwxva4vp6kbnf11g01q5yaq6kmflcmz58f2";
+      };
+      syntax = fetchFromGitHub {
+        owner = "apple";
+        repo = "swift-syntax";
+        rev = "swift-${version}-RELEASE";
+        sha256 = "02zrimxkily6b4iy7wbwj61w8bd13g060ibbk7z3bpymr3m9lrb4";
+      };
+    };
+in stdenv.mkDerivation rec {
+  pname = "swift-format";
+  version = "5.4";
+
+  src = sources.format;
+
+  unpackPhase = ''
+    mkdir src
+    cd src
+
+    export SWIFT_SOURCE_ROOT=$PWD
+
+    cp -r ${sources.format} swift-format
+    cp -r ${sources.argumentParser} swift-argument-parser
+    cp -r ${sources.syntax} swift-syntax
+
+    chmod -R u+w .
+  '';
+
+  configurePhase = ''
+    export SWIFT_FORMAT_ROOT=$SWIFT_SOURCE_ROOT/swift-format
+  '';
+
+  buildPhase = ''
+    cd $SWIFT_FORMAT_ROOT
+    SWIFTCI_USE_LOCAL_DEPS=1 /usr/bin/swift build -c release \
+      --disable-sandbox \
+      --manifest-cache none \
+      --disable-build-manifest-caching \
+      --disable-repository-cache
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -m 0555 $SWIFT_FORMAT_ROOT/.build/release/swift-format $out/bin/swift-format
+  '';
+
+  sandboxProfile = ''
+    (allow file-read* file-write* process-exec mach-lookup)
+    (deny file-read* file-write* process-exec mach-lookup (subpath "/usr/local") (with no-log))
+  '';
+
+  meta = with lib; {
+    description = ''
+      Provides the formatting technology for SourceKit-LSP and the building blocks
+      for doing code formatting transformations.
+    '';
+    homepage = "https://github.com/apple/swift-format";
+    license = licenses.asl20;
+    maintainers = [ maintainers.rgnns ];
+    platforms = platforms.darwin;
+    hydraPlatforms = [];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c53485f5dea4..03736cac71ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14817,6 +14817,8 @@ with pkgs;
 
   swarm = callPackage ../development/tools/analysis/swarm { };
 
+  swift-format = callPackage ../development/tools/swift-format { };
+
   swiftformat = callPackage ../development/tools/swiftformat { };
 
   symfony-cli = callPackage ../development/tools/symfony-cli { };
