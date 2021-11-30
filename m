From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.dataspell: init at 2022.3.1
Date: Tue, 30 Nov 2021 17:14:23 +0000
Message-ID: <148037.patch.ed2dcef55f1f@nixpkgs.nixlore.dev>
In-Reply-To: <148037@nixpkgs.nixlore.dev>
References: <148037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148037/commits/ed2dcef55f1fce070debfab74274a8cc04c2566f
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/default.nix             | 29 +++++++++++++++++++
 .../editors/jetbrains/versions.json           | 27 +++++++++++++++++
 2 files changed, 56 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 1208db442417..ce67d300b5f5 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -109,6 +109,22 @@ let
       };
     });
 
+  buildDataSpell = { pname, version, src, license, description, wmClass, ... }:
+    (mkJetBrainsProduct {
+      inherit pname version src wmClass jdk;
+      product = "DataSpell";
+      meta = with lib; {
+        homepage = "https://www.jetbrains.com/dataspell/";
+        inherit description license platforms;
+        longDescription = ''
+          JetBrains DataSpell is an IDE for data science with intelligent
+          Jupyter notebooks, interactive Python scripts, and lots of other
+          built-in tools.
+        '';
+        maintainers = with maintainers; [ sei40kr ];
+      };
+    });
+
   buildGoland = { pname, version, src, license, description, wmClass, ... }:
     (mkJetBrainsProduct {
       inherit pname version src wmClass jdk;
@@ -339,6 +355,19 @@ in
     update-channel = products.gateway.update-channel;
   };
 
+  dataspell = buildDataSpell rec {
+    pname = "dataspell";
+    version = products.dataspell.version;
+    description = "The IDE for Professional Data Scientists";
+    license = lib.licenses.unfree;
+    src = fetchurl {
+      url = products.dataspell.url;
+      sha256 = products.dataspell.sha256;
+    };
+    wmClass = "jetbrains-dataspell";
+    update-channel = products.dataspell.update-channel;
+  };
+
   goland = buildGoland rec {
     pname = "goland";
     version = products.goland.version;
diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index 3908bd1d9efd..59c88b469791 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -27,6 +27,15 @@
       "version-major-minor": "2022.3",
       "build_number": "223.6646.21"
     },
+    "dataspell": {
+      "update-channel": "DataSpell RELEASE",
+      "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
+      "version": "2022.3.1",
+      "sha256": "5f35ba820d10b28c4d430206a4b9dd4ed71b2581dcdd99f73fb512266d49482b",
+      "url": "https://download.jetbrains.com/python/dataspell-2022.3.1.tar.gz",
+      "version-major-minor": "2022.1",
+      "build_number": "223.8214.61"
+    },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
@@ -146,6 +155,15 @@
       "version-major-minor": "2022.3",
       "build_number": "223.6646.21"
     },
+    "dataspell": {
+      "update-channel": "DataSpell RELEASE",
+      "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
+      "version": "2022.3.1",
+      "sha256": "ec54a766a3fa51df2660e0dccf261ec560a3242eb5eeb9851f45449fe6614fee",
+      "url": "https://download.jetbrains.com/python/dataspell-2022.3.1.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "223.8214.61"
+    },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
@@ -265,6 +283,15 @@
       "version-major-minor": "2022.3",
       "build_number": "223.6646.21"
     },
+    "dataspell": {
+      "update-channel": "DataSpell RELEASE",
+      "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
+      "version": "2022.3.1",
+      "sha256": "176bfce793216c1bb6e683b656b58a068e93c6bc6d2f51c0776a151dfa3bec1f",
+      "url": "https://download.jetbrains.com/python/dataspell-2022.3.1-aarch64.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "223.8214.61"
+    },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
