From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sdbus-cpp: reorder inputs
Date: Sun, 21 May 2023 01:33:28 +0000
Message-ID: <233127.patch.d08244879f40@nixpkgs.nixlore.dev>
In-Reply-To: <233127@nixpkgs.nixlore.dev>
References: <233127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233127/commits/d08244879f40f918293ea8ba9bf8195550906f83
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sdbus-cpp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/sdbus-cpp/default.nix b/pkgs/development/libraries/sdbus-cpp/default.nix
index a00d9d4d9da9..02feea64a971 100644
--- a/pkgs/development/libraries/sdbus-cpp/default.nix
+++ b/pkgs/development/libraries/sdbus-cpp/default.nix
@@ -2,9 +2,9 @@
 , stdenv
 , fetchFromGitHub
 , cmake
+, expat
 , pkg-config
 , systemd
-, expat
 }:
 
 stdenv.mkDerivation rec {
@@ -24,15 +24,15 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    systemd
     expat
+    systemd
   ];
 
   cmakeFlags = [
     "-DBUILD_CODE_GEN=ON"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/Kistler-Group/sdbus-cpp";
     changelog = "https://github.com/Kistler-Group/sdbus-cpp/blob/v${version}/ChangeLog";
     description = "High-level C++ D-Bus library designed to provide easy-to-use yet powerful API";
