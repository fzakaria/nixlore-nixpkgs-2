From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proj: support cross compile
Date: Sat, 30 Apr 2022 02:17:19 +0000
Message-ID: <170979.patch.ac0a7e8e053c@nixpkgs.nixlore.dev>
In-Reply-To: <170979@nixpkgs.nixlore.dev>
References: <170979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170979/commits/ac0a7e8e053c405ae151ab62097f6588daabf531
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a cmakeFlag to point to a sqlite3 binary that can be run at build
time
---
 pkgs/development/libraries/proj/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
index a8e42fb6fb17..a5a19dc9db2e 100644
--- a/pkgs/development/libraries/proj/default.nix
+++ b/pkgs/development/libraries/proj/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , cmake
 , pkg-config
+, buildPackages
 , sqlite
 , libtiff
 , curl
@@ -33,6 +34,7 @@ stdenv.mkDerivation rec {
     "-DUSE_EXTERNAL_GTEST=ON"
     "-DRUN_NETWORK_DEPENDENT_TESTS=OFF"
     "-DNLOHMANN_JSON_ORIGIN=external"
+    "-DEXE_SQLITE3=${buildPackages.sqlite}/bin/sqlite3"
   ];
 
   preCheck =
