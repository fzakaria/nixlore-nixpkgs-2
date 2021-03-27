From: "Ethan Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] update
Date: Sat, 27 Mar 2021 22:32:26 +0000
Message-ID: <117846.patch.f6ecdb77cb5d@nixpkgs.nixlore.dev>
In-Reply-To: <117846@nixpkgs.nixlore.dev>
References: <117846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117846/commits/f6ecdb77cb5d7cb43a6b45b71e70d47d02cf269e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/bitflowers/default.nix        | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/bitflowers/default.nix b/pkgs/applications/blockchains/bitflowers/default.nix
index 358c5fd03017..9bf3e5547df3 100644
--- a/pkgs/applications/blockchains/bitflowers/default.nix
+++ b/pkgs/applications/blockchains/bitflowers/default.nix
@@ -2,6 +2,10 @@
 , stdenv
 , qmake
 , fetchFromGitHub
+, leveldb
+, binutils-unwrapped
+, boost
+, db
 , wrapQtAppsHook }:
 
 stdenv.mkDerivation rec {
@@ -20,10 +24,22 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     qmake
     wrapQtAppsHook
+    boost
+    binutils-unwrapped
   ];
 
-  # buildInputs = [
-  # ];
+  buildInputs = [
+    leveldb
+    db
+    boost
+  ];
+
+  buildPhase = ''
+    patchShebangs share/genbuild.sh
+    make clean
+    make
+  '';
+
   meta = with lib; {
     homepage = "https://bit-flowers.com/";
     longDescription = ''
