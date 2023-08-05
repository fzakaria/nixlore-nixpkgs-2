From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capstone_5: init at 5.0
Date: Sat, 05 Aug 2023 11:34:24 +0000
Message-ID: <247326.patch.bcd37294929e@nixpkgs.nixlore.dev>
In-Reply-To: <247326@nixpkgs.nixlore.dev>
References: <247326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247326/commits/bcd37294929e9f9cf358f235fc174277206e62e5
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/capstone/4.nix     | 35 +++++++++++++++++++
 .../libraries/capstone/default.nix            | 14 ++++++--
 pkgs/top-level/all-packages.nix               |  4 ++-
 3 files changed, 49 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/libraries/capstone/4.nix

diff --git a/pkgs/development/libraries/capstone/4.nix b/pkgs/development/libraries/capstone/4.nix
new file mode 100644
index 000000000000..dd31e9feaf62
--- /dev/null
+++ b/pkgs/development/libraries/capstone/4.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, cmake
+, fetchFromGitHub
+, fixDarwinDylibNames
+}:
+
+stdenv.mkDerivation rec {
+  pname = "capstone";
+  version = "4.0.2";
+
+  src = fetchFromGitHub {
+    owner = "capstone-engine";
+    repo = "capstone";
+    rev = version;
+    sha256 = "sha256-XMwQ7UaPC8YYu4yxsE4bbR3leYPfBHu5iixSLz05r3g=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ] ++ lib.optionals stdenv.isDarwin [
+    fixDarwinDylibNames
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Advanced disassembly library";
+    homepage    = "http://www.capstone-engine.org";
+    license     = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ thoughtpolice ris ];
+    mainProgram = "cstool";
+    platforms   = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/capstone/default.nix b/pkgs/development/libraries/capstone/default.nix
index ff33c7bd0979..b4897d005331 100644
--- a/pkgs/development/libraries/capstone/default.nix
+++ b/pkgs/development/libraries/capstone/default.nix
@@ -2,20 +2,28 @@
 , stdenv
 , cmake
 , fetchFromGitHub
+, fetchpatch
 , fixDarwinDylibNames
 }:
 
 stdenv.mkDerivation rec {
   pname = "capstone";
-  version = "4.0.2";
+  version = "5.0";
 
   src = fetchFromGitHub {
-    owner = "aquynh";
+    owner = "capstone-engine";
     repo = "capstone";
     rev = version;
-    sha256 = "sha256-XMwQ7UaPC8YYu4yxsE4bbR3leYPfBHu5iixSLz05r3g=";
+    sha256 = "sha256-+CdGp05TCnxPeNG69BFaQEkjcn3Zb7SSyHlnHEWlei0=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/capstone-engine/capstone/commit/b0d1725379a65b31fb5f637f81f1c12a1a2e840c.patch";
+      sha256 = "sha256-65xPXKv0apL5TFGiUnS/lcKX3mz7Yne1W/kLX252fCU=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
   ] ++ lib.optionals stdenv.isDarwin [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 288098666707..ee179588adda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4439,7 +4439,9 @@ with pkgs;
 
   candle = libsForQt5.callPackage ../applications/misc/candle { };
 
-  capstone = callPackage ../development/libraries/capstone { };
+  capstone = callPackage ../development/libraries/capstone/4.nix { };
+
+  capstone_5 = callPackage ../development/libraries/capstone { };
 
   keystone = callPackage ../development/libraries/keystone { };
 
