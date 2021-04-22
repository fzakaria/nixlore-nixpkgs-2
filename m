From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixFlakes: enable flakes,nix-command via patch
Date: Thu, 22 Apr 2021 04:34:14 +0000
Message-ID: <120141.patch.f94876e77b7d@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141/commits/f94876e77b7de2bfd0960cd53fedf7bac7d998d1
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix      | 11 +++--------
 .../package-management/nix/enable-flakes.patch     | 14 ++++++++++++++
 2 files changed, 17 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/tools/package-management/nix/enable-flakes.patch

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 46f11322484a..fa088e04fe54 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -227,13 +227,8 @@ in rec {
     inherit storeDir stateDir confDir boehmgc;
   });
 
-  nixFlakes = callPackage ({ makeWrapper, runCommand, ... }:
-    runCommand "nix-flakes" { buildInputs = [ makeWrapper ]; } ''
-      mkdir -p $out/bin
-        for bin in ${nixUnstable}/bin/*; do
-          makeWrapper $bin $out/bin/$(basename $bin) \
-            --suffix NIX_CONFIG "\n" "experimental-features = nix-command flakes"
-        done;
-    '') {};
+  nixFlakes = nixUnstable.overrideAttrs (prev: {
+    patches = (prev.patches or []) ++ [ ./enable-flakes.patch ];
+  });
 
 }
diff --git a/pkgs/tools/package-management/nix/enable-flakes.patch b/pkgs/tools/package-management/nix/enable-flakes.patch
new file mode 100644
index 000000000000..998067449b7f
--- /dev/null
+++ b/pkgs/tools/package-management/nix/enable-flakes.patch
@@ -0,0 +1,14 @@
+diff --git a/src/libstore/globals.hh b/src/libstore/globals.hh
+index 3e4ead76c..81d407236 100644
+--- a/src/libstore/globals.hh
++++ b/src/libstore/globals.hh
+@@ -923,7 +923,8 @@ public:
+           value.
+           )"};
+ 
+-    Setting<Strings> experimentalFeatures{this, {}, "experimental-features",
++    Setting<Strings> experimentalFeatures{
++        this, {"flakes", "nix-command"}, "experimental-features",
+         "Experimental Nix features to enable."};
+ 
+     bool isExperimentalFeatureEnabled(const std::string & name);
