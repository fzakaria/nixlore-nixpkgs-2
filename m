From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mongodb-5_0: init at 5.0.3
Date: Tue, 16 Nov 2021 23:33:35 +0000
Message-ID: <146324.patch.1b73f5383c86@nixpkgs.nixlore.dev>
In-Reply-To: <146324@nixpkgs.nixlore.dev>
References: <146324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146324/commits/1b73f5383c8657ffefad9f8674e73f4ae9bb1637
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/v5_0.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  7 +++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/servers/nosql/mongodb/v5_0.nix

diff --git a/pkgs/servers/nosql/mongodb/v5_0.nix b/pkgs/servers/nosql/mongodb/v5_0.nix
new file mode 100644
index 000000000000..8b66abfb9214
--- /dev/null
+++ b/pkgs/servers/nosql/mongodb/v5_0.nix
@@ -0,0 +1,18 @@
+{ stdenv, callPackage, lib, sasl, boost, Security, CoreFoundation, cctools }:
+
+let
+  buildMongoDB = callPackage ./mongodb.nix {
+    inherit sasl;
+    inherit boost;
+    inherit Security;
+    inherit CoreFoundation;
+    inherit cctools;
+  };
+in buildMongoDB {
+  version = "5.0.3";
+  sha256 = "sha256-4Br6Q20Cdd55BwRJg37+NDpycUMs3PLttp6a5hrAN90=";
+  patches =
+   [ ./forget-build-dependencies-4-2.patch ]
+   ++
+   lib.optionals stdenv.isDarwin [ ./asio-no-experimental-string-view-4-2.patch ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdc450aec343..a25fa61f11b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21108,6 +21108,13 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
 
+  mongodb-5_0 = callPackage ../servers/nosql/mongodb/v5_0.nix {
+    sasl = cyrus_sasl;
+    boost = boost169;
+    inherit (darwin) cctools;
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
+
   nginx-sso = callPackage ../servers/nginx-sso { };
 
   percona-server56 = callPackage ../servers/sql/percona/5.6.x.nix { };
