From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mongodb: unbreak version 3.4
Date: Sun, 16 Jan 2022 09:25:01 +0000
Message-ID: <155194.patch.3ed5cf93b9b0@nixpkgs.nixlore.dev>
In-Reply-To: <155194@nixpkgs.nixlore.dev>
References: <155194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155194/commits/3ed5cf93b9b00d07fd0a5fd3455059418dc14136
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 3.4, the last version to ship with the AGPL3 license and built
by hydra, does not require python in buildInputs or nativeBuildInputs at
all. Remove it for the old version to let the package be built again.

Signed-off-by: Rouven Czerwinski <rouven@czerwinskis.de>
---
 pkgs/servers/nosql/mongodb/mongodb.nix | 4 ++--
 pkgs/servers/nosql/mongodb/v3_4.nix    | 1 -
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index afe0890a8794..917d3b20571e 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -54,11 +54,11 @@ in stdenv.mkDerivation rec {
     libyamlcpp
     openssl
     pcre-cpp
-    variants.python
     sasl
     snappy
     zlib
-  ] ++ lib.optionals stdenv.isDarwin [ Security CoreFoundation cctools ];
+  ] ++ lib.optionals stdenv.isDarwin [ Security CoreFoundation cctools ]
+  ++ lib.optional (versionAtLeast version "3.6") [ variants.python ] ;
 
   # MongoDB keeps track of its build parameters, which tricks nix into
   # keeping dependencies to build inputs in the final output.
diff --git a/pkgs/servers/nosql/mongodb/v3_4.nix b/pkgs/servers/nosql/mongodb/v3_4.nix
index f5c49f7cf883..666a92004b44 100644
--- a/pkgs/servers/nosql/mongodb/v3_4.nix
+++ b/pkgs/servers/nosql/mongodb/v3_4.nix
@@ -13,5 +13,4 @@ in buildMongoDB {
   sha256 = "0j6mvgv0jnsnvgkl8505bl88kbxkba66qijlpi1la0dd5pd1imfr";
   patches = [ ./forget-build-dependencies-3-4.patch ];
   license = lib.licenses.agpl3;
-  broken = true;
 }
