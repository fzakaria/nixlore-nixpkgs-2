From: "Brian McGee" <brian@41north.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: add Gateway product
Date: Fri, 24 Dec 2021 14:22:47 +0000
Message-ID: <152009.patch.e42871a16559@nixpkgs.nixlore.dev>
In-Reply-To: <152009@nixpkgs.nixlore.dev>
References: <152009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152009/commits/e42871a1655909b447390f2ef6481940286226bf
X-GitHub-Login: brianmcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces a build for the new Gateway product: https://www.jetbrains.com/remote-development/gateway
---
 .../editors/jetbrains/default.nix             | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 5c129fa3f385..dc112184dde0 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -117,6 +117,28 @@ let
       };
     });
 
+  buildGateway = { name, version, src, license, description, wmClass, ... }:
+    (mkJetBrainsProduct {
+      inherit name version src wmClass jdk;
+      product = "Gateway";
+      extraLdPath = [ zlib ];
+      extraWrapperArgs = [
+        ''--set M2_HOME "${maven}/maven"''
+        ''--set M2 "${maven}/maven/bin"''
+      ];
+      meta = with lib; {
+        homepage = "https://www.jetbrains.com/remote-development/gateway/";
+        inherit description license;
+        longDescription = ''
+          JetBrains Gateway is a compact desktop app that allows
+          you to work remotely with a JetBrains IDE without even
+          downloading one.
+        '';
+        maintainers = with maintainers; [ edwtjo gytis-ivaskevicius ];
+        platforms = [ "x86_64-darwin" "i686-darwin" "i686-linux" "x86_64-linux" ];
+      };
+    });
+
   buildMps = { name, version, src, license, description, wmClass, ... }:
     (mkJetBrainsProduct rec {
       inherit name version src wmClass jdk;
@@ -310,6 +332,19 @@ in
     update-channel = "IntelliJ IDEA RELEASE";
   };
 
+  gateway = buildGateway rec {
+    name = "gateway-${version}";
+    version = "213.6461.21"; /* updated by script */
+    description = "Remote Development Gateway by JetBrains";
+    license = lib.licenses.unfree;
+    src = fetchurl {
+      url = "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-${version}.tar.gz";
+      sha256 = "1m90fm9gmxz7igxskw7h15hpm4fz8rd8c0kpjcv09x8a4axdcgmd"; /* updated by script */
+    };
+    wmClass = "jetbrains-gateway";
+    update-channel = "JetBrains Gateway RELEASE";
+  };
+
   mps = buildMps rec {
     name = "mps-${version}";
     version = "2021.2.3"; /* updated by script */
