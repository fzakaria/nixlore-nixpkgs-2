From: "Tavi" <syncopegirl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add minisat to emscriptenPackages.
Date: Wed, 12 Oct 2022 10:07:36 +0000
Message-ID: <195653.patch.40bf01a40f1a@nixpkgs.nixlore.dev>
In-Reply-To: <195653@nixpkgs.nixlore.dev>
References: <195653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195653/commits/40bf01a40f1ac4335f018ba972b48b056316bfd8
X-GitHub-Login: tavi-vi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emscripten-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index d5f820d0d60b..33ce61fe143d 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -180,4 +180,24 @@ rec {
       '';
     });
 
+
+  minisat = (pkgs.minisat.override {
+    stdenv = pkgs.emscriptenStdenv;
+  }).overrideAttrs
+    (old: {
+      propagatedBuildInputs = [ zlib ];
+      CXXFLAGS = "-isystem ${zlib}/include";
+      LDFLAGS = "-L ${zlib}/lib";
+      configurePhase = ''
+        make config prefix="$out"
+      '';
+      buildPhase = ''
+        emmake make lr lsh
+      '';
+      installPhase = ''
+        emmake make install-lib install-headers
+      '';
+      checkPhase = ''
+      '';
+    });
 }
