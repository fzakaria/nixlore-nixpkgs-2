From: "Vladislav Nepogodin" <nepogodin.vlad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ananicy-cpp: unstable-2021-10-13 -> 1.0.1
Date: Mon, 21 Nov 2022 21:41:04 +0000
Message-ID: <202250.patch.4b62739cd1bc@nixpkgs.nixlore.dev>
In-Reply-To: <202250@nixpkgs.nixlore.dev>
References: <202250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202250/commits/4b62739cd1bce9d03d7940e9dbce717310070c03
X-GitHub-Login: vnepogodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/ananicy-cpp/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/misc/ananicy-cpp/default.nix b/pkgs/misc/ananicy-cpp/default.nix
index 25bcaec13267..73fdbb6e3c5a 100644
--- a/pkgs/misc/ananicy-cpp/default.nix
+++ b/pkgs/misc/ananicy-cpp/default.nix
@@ -1,27 +1,27 @@
 { lib
-, gcc11Stdenv
+, stdenv
 , fetchFromGitLab
-, makeWrapper
 , cmake
+, pkg-config
 , spdlog
 , nlohmann_json
 , systemd
 }:
 
-gcc11Stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "ananicy-cpp";
-  version = "unstable-2021-10-13";
+  version = "1.0.1";
 
   src = fetchFromGitLab {
     owner = "ananicy-cpp";
     repo = "ananicy-cpp";
-    rev = "6a14fe7353221c89347eddbbcafb35cf5fee4758";
+    rev = "4d263de226de106bf32bdbf9c181a7185ffe5a52";
     sha256 = "sha256-V0QPXC17ZD2c4MK3DAkzoPgKOU5V5BjfQKUk7I6f8WM=";
   };
 
   nativeBuildInputs = [
-    makeWrapper
     cmake
+    pkg-config
   ];
 
   buildInputs = [
@@ -31,7 +31,7 @@ gcc11Stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DUSE_EXTERNAL_JSON=yON"
+    "-DUSE_EXTERNAL_JSON=ON"
     "-DUSE_EXTERNAL_SPDLOG=ON"
     "-DUSE_EXTERNAL_FMTLIB=ON"
   ];
@@ -41,6 +41,6 @@ gcc11Stdenv.mkDerivation rec {
     description = "Rewrite of ananicy in c++ for lower cpu and memory usage";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ artturin ];
+    maintainers = with maintainers; [ artturin vnepogodin ];
   };
 }
