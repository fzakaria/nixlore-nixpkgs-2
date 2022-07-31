From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] protobufc: 1.3.3 -> 1.4.1
Date: Sun, 31 Jul 2022 02:14:03 +0000
Message-ID: <184061.patch.5b1dd9111713@nixpkgs.nixlore.dev>
In-Reply-To: <184061@nixpkgs.nixlore.dev>
References: <184061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184061/commits/5b1dd911171380aa74b9a53a55eecec7937201ca
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobufc/1.3.nix  | 11 --------
 .../libraries/protobufc/default.nix           | 27 +++++++++++++++++++
 .../libraries/protobufc/generic.nix           | 21 ---------------
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 28 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/development/libraries/protobufc/1.3.nix
 create mode 100644 pkgs/development/libraries/protobufc/default.nix
 delete mode 100644 pkgs/development/libraries/protobufc/generic.nix

diff --git a/pkgs/development/libraries/protobufc/1.3.nix b/pkgs/development/libraries/protobufc/1.3.nix
deleted file mode 100644
index 82126727282c..000000000000
--- a/pkgs/development/libraries/protobufc/1.3.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ callPackage, fetchFromGitHub, ... } @ args:
-
-callPackage ./generic.nix (args // rec {
-  version = "1.3.3";
-  src = fetchFromGitHub {
-    owner = "protobuf-c";
-    repo = "protobuf-c";
-    rev = "v${version}";
-    sha256 = "13948amsjj9xpa4yl6amlyk3ksr96bbd4ngshh2yzflwcslhg6gv";
-  };
-})
diff --git a/pkgs/development/libraries/protobufc/default.nix b/pkgs/development/libraries/protobufc/default.nix
new file mode 100644
index 000000000000..28c15f0ef45e
--- /dev/null
+++ b/pkgs/development/libraries/protobufc/default.nix
@@ -0,0 +1,27 @@
+{ lib, stdenv, fetchFromGitHub
+, autoreconfHook, pkg-config, protobuf, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "protobuf-c";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "protobuf-c";
+    repo = "protobuf-c";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-TJCLzxozuZ8ynrBQ2lKyk03N+QA/lbOwywUjDUdTlbM=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+
+  buildInputs = [ protobuf zlib ];
+
+  meta = with lib; {
+    homepage = "https://github.com/protobuf-c/protobuf-c/";
+    description = "C bindings for Google's Protocol Buffers";
+    license = licenses.bsd2;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/libraries/protobufc/generic.nix b/pkgs/development/libraries/protobufc/generic.nix
deleted file mode 100644
index b64d75076baf..000000000000
--- a/pkgs/development/libraries/protobufc/generic.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, stdenv, src, version
-, autoreconfHook, pkg-config, protobuf, zlib
-, ...
-}:
-
-stdenv.mkDerivation {
-  pname = "protobuf-c";
-  inherit version;
-
-  inherit src;
-
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
-  buildInputs = [ protobuf zlib ];
-
-  meta = with lib; {
-    homepage = "https://github.com/protobuf-c/protobuf-c/";
-    description = "C bindings for Google's Protocol Buffers";
-    license = licenses.bsd2;
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78c8b3cb65d2..7b51a1a1858a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21165,7 +21165,7 @@ with pkgs;
   protobuf3_8 = callPackage ../development/libraries/protobuf/3.8.nix { };
   protobuf3_7 = callPackage ../development/libraries/protobuf/3.7.nix { };
 
-  protobufc = callPackage ../development/libraries/protobufc/1.3.nix { };
+  protobufc = callPackage ../development/libraries/protobufc { };
 
   protolock = callPackage ../development/libraries/protolock { };
 
