From: "Tomo" <68489118+Tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] poco: format with nixpkgs-fmt
Date: Wed, 17 May 2023 03:30:28 +0000
Message-ID: <232337.patch.1d19bc847e31@nixpkgs.nixlore.dev>
In-Reply-To: <232337@nixpkgs.nixlore.dev>
References: <232337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232337/commits/1d19bc847e318e73102e64d7a6adff1a2495621e
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/poco/default.nix | 33 ++++++++++++++++++---
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/poco/default.nix b/pkgs/development/libraries/poco/default.nix
index 1459d605acbe..9a9c563fa949 100644
--- a/pkgs/development/libraries/poco/default.nix
+++ b/pkgs/development/libraries/poco/default.nix
@@ -1,4 +1,16 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, zlib, pcre2, expat, sqlite, openssl, unixODBC, libmysqlclient }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, zlib
+, pcre2
+, expat
+, sqlite
+, openssl
+, unixODBC
+, libmysqlclient
+}:
 
 stdenv.mkDerivation rec {
   pname = "poco";
@@ -12,10 +24,23 @@ stdenv.mkDerivation rec {
     rev = "poco-${version}-release";
   };
 
-  nativeBuildInputs = [ cmake pkg-config ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    unixODBC
+    libmysqlclient
+  ];
 
-  buildInputs = [ unixODBC libmysqlclient ];
-  propagatedBuildInputs = [ zlib pcre2 expat sqlite openssl ];
+  propagatedBuildInputs = [
+    zlib
+    pcre2
+    expat
+    sqlite
+    openssl
+  ];
 
   outputs = [ "out" "dev" ];
 
