From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] use .dylib/.dll/.so depending on host platform
Date: Tue, 08 Aug 2023 12:45:29 +0000
Message-ID: <247936.patch.43621e4fb412@nixpkgs.nixlore.dev>
In-Reply-To: <247936@nixpkgs.nixlore.dev>
References: <247936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247936/commits/43621e4fb412473fa66bf9f5cd8028abef193ead
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/tango-controls/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/system/tango-controls/default.nix b/pkgs/applications/system/tango-controls/default.nix
index 579e21c823e5..490ed7a151df 100644
--- a/pkgs/applications/system/tango-controls/default.nix
+++ b/pkgs/applications/system/tango-controls/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ omniorb_4_2 cppzmq zeromq libjpeg_turbo ];
 
   cmakeFlags = [
-    "-DMySQL_LIBRARY_RELEASE=${mariadb-connector-c}/lib/mariadb/libmariadb.so"
+    "-DMySQL_LIBRARY_RELEASE=${mariadb-connector-c}/lib/mariadb/libmariadb${stdenv.hostPlatform.extensions.sharedLibrary}"
     "-DMySQL_INCLUDE_DIR=${mariadb-connector-c.dev}/include/mariadb"
     "-DMySQL_EXECUTABLE=${mariadb-connector-c}/bin/mariadb"
     "-DCMAKE_VERBOSE_MAKEFILE=TRUE"
