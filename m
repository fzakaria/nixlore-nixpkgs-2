From: "sioodmy" <sioodmy@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cloneit: init at 0.1.0
Date: Thu, 03 Nov 2022 17:10:46 +0000
Message-ID: <199374.patch.957a05eb7efe@nixpkgs.nixlore.dev>
In-Reply-To: <199374@nixpkgs.nixlore.dev>
References: <199374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199374/commits/957a05eb7efe4765c25e171e5d283860f897c2c4
X-GitHub-Login: sioodmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cloneit/default.nix | 32 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/misc/cloneit/default.nix

diff --git a/pkgs/tools/misc/cloneit/default.nix b/pkgs/tools/misc/cloneit/default.nix
new file mode 100644
index 000000000000..0e4aea25fd60
--- /dev/null
+++ b/pkgs/tools/misc/cloneit/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  stdenv,
+  openssl,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "cloneit";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "alok8bb";
+    repo = "cloneit";
+    rev = version;
+    sha256 = "CyR/vdg6xqlxmv8jOXka3JIBhi8zafHiBOL67XLf5KM=";
+  };
+
+  cargoSha256 = "zhsFIU7gmP4gR5NhrFslFSvYIXH1fxJLZU8nV67PluQ=";
+
+  nativeBuildInputs = [pkg-config];
+
+  buildInputs = [openssl];
+  meta = with lib; {
+    description = "A cli tool to download specific GitHub directories or files ";
+    homepage = "https://github.com/alok8bb/cloneit";
+    license = licenses.mit;
+    maintainers = with maintainers; [sioodmy];
+    mainProgram = "cloneit";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 489cfa2ddf88..a5eaeaf8dae8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2493,6 +2493,8 @@ with pkgs;
 
   crcpp = callPackage ../development/libraries/crcpp { };
 
+  cloneit = callPackage ../tools/misc/cloneit { };
+
   cudd = callPackage ../development/libraries/cudd { };
 
   cue = callPackage ../development/tools/cue {
