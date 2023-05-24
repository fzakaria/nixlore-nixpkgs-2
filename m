From: "Vanilla" <osu_Vanilla@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbson: 1.9.5 -> 1.13.0
Date: Wed, 24 May 2023 10:44:59 +0000
Message-ID: <233796.patch.e25729daa9b2@nixpkgs.nixlore.dev>
In-Reply-To: <233796@nixpkgs.nixlore.dev>
References: <233796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233796/commits/e25729daa9b2fbef07f61f3eb590e59fec0603d5
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libbson/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libbson/default.nix b/pkgs/development/libraries/libbson/default.nix
index e03d7c194847..24a43b8d67ab 100644
--- a/pkgs/development/libraries/libbson/default.nix
+++ b/pkgs/development/libraries/libbson/default.nix
@@ -2,15 +2,20 @@
 
 stdenv.mkDerivation rec {
   pname = "libbson";
-  version = "1.9.5";
+  version = "1.13.0";
 
   src = fetchFromGitHub {
     owner = "mongodb";
-    repo = "libbson";
+    repo = "mongo-c-driver";
     rev = version;
-    sha256 = "16rmzxhhmbvhp4q6qac5j9c74z2pcg5raag5w16mynzikdd2l05b";
+    sha256 = "sha256-15YKd5zfvEpsPpJX5DtXhDl3kErMGfCCGNAhQul01nk=";
   };
 
+  cmakeFlags = [
+    "-DENABLE_MONGOC=OFF"
+    "-DENABLE_BSON=ON"
+  ];
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ perl ];
 
