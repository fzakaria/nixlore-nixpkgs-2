From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poco: propagate required build inputs
Date: Thu, 03 Jun 2021 06:19:50 +0000
Message-ID: <125468.patch.c7c49f8bc93d@nixpkgs.nixlore.dev>
In-Reply-To: <125468@nixpkgs.nixlore.dev>
References: <125468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125468/commits/c7c49f8bc93dbf6eba7c02ea6a2ff5ffc4f5b5bc
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make sure poco's cmake scripts can find them
---
 pkgs/development/libraries/poco/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/poco/default.nix b/pkgs/development/libraries/poco/default.nix
index 8f963bb366a9..24dfdd5c490c 100644
--- a/pkgs/development/libraries/poco/default.nix
+++ b/pkgs/development/libraries/poco/default.nix
@@ -12,7 +12,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkg-config ];
 
-  buildInputs = [ zlib pcre expat sqlite openssl unixODBC libmysqlclient ];
+  buildInputs = [ expat sqlite openssl unixODBC libmysqlclient ];
+  propagatedBuildInputs = [ zlib pcre ];
 
   MYSQL_DIR = libmysqlclient;
   MYSQL_INCLUDE_DIR = "${MYSQL_DIR}/include/mysql";
