From: "ThreshMain" <martinkos007@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.gateway: init at 213.5744.213
Date: Tue, 30 Nov 2021 17:10:06 +0000
Message-ID: <148035.patch.0333fd791901@nixpkgs.nixlore.dev>
In-Reply-To: <148035@nixpkgs.nixlore.dev>
References: <148035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148035/commits/0333fd7919012fd36a876150601a6affab674550
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/default.nix             | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 3f07b10a329d..f128eac392ae 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -69,6 +69,24 @@ let
       };
     });
 
+  buildGateway = { name, version, src, license, description, wmClass, ... }:
+    (mkJetBrainsProduct {
+      inherit name version src wmClass jdk;
+      product = "Gateway";
+      meta = with lib; {
+        homepage = "https://www.jetbrains.com/remote-development/gateway/";
+        inherit description license;
+        longDescription = ''
+          Experience a new compact application that connects you to
+          any of your remote machines  via SSH without any hassle.
+          It serves as a single entry point to all your remote work,
+          and you don’t even need to have a JetBrains IDE installed.
+        '';
+        maintainers = with maintainers; [ ];
+        platforms = platforms.linux;
+      };
+    });
+
   buildGoland = { name, version, src, license, description, wmClass, ... }:
     (mkJetBrainsProduct {
       inherit name version src wmClass jdk;
@@ -275,6 +293,19 @@ in
     update-channel = "DataGrip RELEASE";
   };
 
+  gateway = buildGateway rec {
+    name = "gateway-${version}";
+    version = "213.5744.213";
+    description = "Remote Development";
+    license = lib.licenses.unfree;
+    src = fetchurl {
+      url = "https://download-cdn.jetbrains.com/idea/gateway/JetBrainsGateway-${version}.tar.gz";
+      sha256 = "d48d661d163f76b5313b1aad287ddfc3dffea97421a15ae39c4770d8baf2f6ea";
+    };
+    wmClass = "jetbrains-gateway";
+    update-channel = "JetBrains Gateway RELEASE";
+  };
+
   goland = buildGoland rec {
     name = "goland-${version}";
     version = "2021.3.3"; /* updated by script */
