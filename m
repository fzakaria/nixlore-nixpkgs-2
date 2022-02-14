From: "Diogo Xavier" <diogoxavierpinto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages.spectral-cli: init at 6.2.1
Date: Mon, 14 Feb 2022 19:49:55 +0000
Message-ID: <160033.patch.d22d105c3f32@nixpkgs.nixlore.dev>
In-Reply-To: <160033@nixpkgs.nixlore.dev>
References: <160033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160033/commits/d22d105c3f32ee0f802b3afb195029fce0e23726
X-GitHub-Login: diogox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default.nix     |  4 ++++
 .../node-packages/node-packages.json           |  1 +
 .../node-packages/node-packages.nix            | 18 ++++++++++++++++++
 3 files changed, 23 insertions(+)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 9572ddef5d35..1955ff3c3f1e 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -475,6 +475,10 @@ let
       ];
     };
 
+    spectral-cli = super.spectral-cli.override {
+      buildInputs = [ self.node-gyp-build ];
+    };
+
     thelounge = super.thelounge.override {
       buildInputs = [ self.node-pre-gyp ];
       postInstall = ''
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index fe909a997d16..7d69d0518f2c 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -264,6 +264,7 @@
 , "smartdc"
 , "snyk"
 , "socket.io"
+, "spectral-cli"
 , "speed-test"
 , "sql-formatter"
 , "ssb-server"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index e87a22d776bf..7e1779cf9b4a 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -133225,6 +133225,24 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  spectral-cli = nodeEnv.buildNodePackage {
+    name = "spectral-cli";
+    packageName = "spectral-cli";
+    version = "6.2.1";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/@stoplight/spectral-cli/-/spectral-cli-6.2.1.tgz";
+      sha512 = "KXDYZ9dszj6bzvnEMRYvxgeTHU74QBFL54XKtP3nyMuJ81CFYtABZ3bAzL2EdFUaEwjOBOgENyFj3R7oTzDyyw==";
+    };
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "A flexible JSON/YAML linter for creating automated style guides, with baked in support for OpenAPI v2 & v3.";
+      homepage = "https://github.com/stoplightio/spectral#readme";
+      license = "Apache-2.0";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   yo = nodeEnv.buildNodePackage {
     name = "yo";
     packageName = "yo";
