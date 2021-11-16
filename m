From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mongodb-4_4: init at 4.4.10
Date: Tue, 16 Nov 2021 23:33:34 +0000
Message-ID: <146324.patch.385442bb18f0@nixpkgs.nixlore.dev>
In-Reply-To: <146324@nixpkgs.nixlore.dev>
References: <146324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146324/commits/385442bb18f05ae8037577fd7a2044b573830999
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/v4_4.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  7 +++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/servers/nosql/mongodb/v4_4.nix

diff --git a/pkgs/servers/nosql/mongodb/v4_4.nix b/pkgs/servers/nosql/mongodb/v4_4.nix
new file mode 100644
index 000000000000..63ec85a74a03
--- /dev/null
+++ b/pkgs/servers/nosql/mongodb/v4_4.nix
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
+  version = "4.4.10";
+  sha256 = "sha256-3SLK/UoO6LzjotCnduCSuPD/GTvrp9Fxj2uKxfngyeY=";
+  patches =
+   [ ./forget-build-dependencies-4-2.patch ]
+   ++
+   lib.optionals stdenv.isDarwin [ ./asio-no-experimental-string-view-4-2.patch ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d419999229d5..bdc450aec343 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21101,6 +21101,13 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
 
+  mongodb-4_4 = callPackage ../servers/nosql/mongodb/v4_4.nix {
+    sasl = cyrus_sasl;
+    boost = boost169;
+    inherit (darwin) cctools;
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
+
   nginx-sso = callPackage ../servers/nginx-sso { };
 
   percona-server56 = callPackage ../servers/sql/percona/5.6.x.nix { };
