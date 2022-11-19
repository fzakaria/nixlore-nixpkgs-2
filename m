From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluentd: add patch for CVE-2022-39379
Date: Sat, 19 Nov 2022 00:33:18 +0000
Message-ID: <201829.patch.ef1139421900@nixpkgs.nixlore.dev>
In-Reply-To: <201829@nixpkgs.nixlore.dev>
References: <201829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201829/commits/ef1139421900e8d3c29998c90e63e01c20922c31
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fluentd/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fluentd/default.nix b/pkgs/tools/misc/fluentd/default.nix
index 82ea02aae680..7010c4f71bc9 100644
--- a/pkgs/tools/misc/fluentd/default.nix
+++ b/pkgs/tools/misc/fluentd/default.nix
@@ -1,4 +1,4 @@
-{ lib, bundlerEnv, ruby, bundlerUpdateScript }:
+{ lib, bundlerEnv, ruby, bundlerUpdateScript, defaultGemConfig, fetchpatch }:
 
 bundlerEnv {
   inherit ruby;
@@ -6,6 +6,19 @@ bundlerEnv {
   pname = "fluentd";
   gemdir = ./.;
 
+  gemConfig = defaultGemConfig // {
+    fluentd = attrs: {
+      dontBuild = false;
+      patches = [
+        (fetchpatch {
+          name = "CVE-2022-39379.patch";
+          url = "https://github.com/fluent/fluentd/commit/48e5b85dab1b6d4c273090d538fc11b3f2fd8135.patch";
+          hash = "sha256-BNREUXe8EQ1rsJSXUFVGyuDyC6XX2uEDTke+WarK/Vg=";
+        })
+      ];
+    };
+  };
+
   passthru.updateScript = bundlerUpdateScript "fluentd";
 
   meta = with lib; {
