From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] funlisp: init at 1.2.0
Date: Mon, 06 Mar 2023 00:54:52 +0000
Message-ID: <219773.patch.0bd6b820bccb@nixpkgs.nixlore.dev>
In-Reply-To: <219773@nixpkgs.nixlore.dev>
References: <219773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219773/commits/0bd6b820bccb12a4babaf4473c0438502fa471cd
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Henner Zeller <h.zeller@acm.org>
---
 .../interpreters/funlisp/default.nix          | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/interpreters/funlisp/default.nix

diff --git a/pkgs/development/interpreters/funlisp/default.nix b/pkgs/development/interpreters/funlisp/default.nix
new file mode 100644
index 000000000000..cbc1fdcf6a56
--- /dev/null
+++ b/pkgs/development/interpreters/funlisp/default.nix
@@ -0,0 +1,41 @@
+{ lib, stdenv
+, fetchurl
+, libedit
+}:
+
+stdenv.mkDerivation rec {
+  name = "funlisp";
+  version = "1.2.0";
+
+  src = fetchurl {
+    url = "https://github.com/brenns10/funlisp/releases/download/v${version}/funlisp-${version}.tar.gz";
+    hash = "sha256-sO9XbGUZOCVfY0IsJLieLspPs+pVruveFNOxYNQJmf0=";
+  };
+
+  enableParallelBuilding = true;
+
+  buildInputs = [ libedit ];
+
+  installPhase = ''
+     # Install library
+     make PREFIX=$out install
+
+     # Default install only includes the library and manpage, so install
+     # useful repl binary manually.
+     install -d $out/bin
+     install bin/funlisp $out/bin
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    # Simple smoke test
+    test $(bin/funlisp <(echo "(print (* 2 21))")) -eq 42
+  '';
+
+  meta = with lib; {
+    description = "Simple, embeddable lisp interpreter";
+    homepage = "https://github.com/brenns10/funlisp";
+    license = licenses.bsd3;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 090f5a4123cb..a1c7a3c2a866 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16500,6 +16500,8 @@ with pkgs;
 
   inherit (beam.packages.erlangR21) lfe lfe_1_3;
 
+  funlisp = callPackage ../development/interpreters/funlisp { };
+
   gnudatalanguage = callPackage ../development/interpreters/gnudatalanguage {
     inherit (llvmPackages) openmp;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
