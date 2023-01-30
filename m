From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/61] googletest fix
Date: Mon, 30 Jan 2023 10:01:54 +0000
Message-ID: <213532.patch.5f950a644730@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/5f950a64473076e2e0f0d1563b74f3851ccab97d
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/googletest/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/googletest/default.nix b/pkgs/development/libraries/googletest/default.nix
index f9a46e782984..b17af4095e54 100644
--- a/pkgs/development/libraries/googletest/default.nix
+++ b/pkgs/development/libraries/googletest/default.nix
@@ -19,6 +19,13 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
+  # remove bad prefix of INTERFACE_INCLUDE_DIRECTORIES
+  # based on pkgs/development/libraries/oneDNN/default.nix
+  postInstall = ''
+    substituteInPlace $out/lib/cmake/GTest/GTestTargets.cmake \
+      --replace "\''${_IMPORT_PREFIX}/" ""
+  '';
+
   meta = {
     homepage = "https://github.com/google/googletest";
     description = "Google Testing and Mocking Framework";
