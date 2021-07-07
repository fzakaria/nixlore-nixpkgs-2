From: "Mike Purvis" <mpurvis@clearpath.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add back python3 dep.
Date: Wed, 07 Jul 2021 01:56:20 +0000
Message-ID: <129491.patch.bc8249d79b1d@nixpkgs.nixlore.dev>
In-Reply-To: <129491@nixpkgs.nixlore.dev>
References: <129491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129491/commits/bc8249d79b1df6093262e86602d49274a5e74b51
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/flann/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/flann/default.nix b/pkgs/development/libraries/flann/default.nix
index a2bee6f1c69c..c3fdb6ec6a93 100644
--- a/pkgs/development/libraries/flann/default.nix
+++ b/pkgs/development/libraries/flann/default.nix
@@ -4,6 +4,7 @@
 , fetchpatch
 , lz4
 , pkg-config
+, python3
 , stdenv
 , unzip
 , enablePython ? false
@@ -61,6 +62,8 @@ in stdenv.mkDerivation {
 
   propagatedBuildInputs = [ lz4 ];
 
+  buildInputs = lib.optionals enablePython [ python3 ];
+
   meta = {
     homepage = "http://people.cs.ubc.ca/~mariusm/flann/";
     license = lib.licenses.bsd3;
