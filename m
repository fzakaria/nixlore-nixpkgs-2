From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mongodb: mark package versions < 4.2 as broken
Date: Sun, 16 Jan 2022 09:25:00 +0000
Message-ID: <155194.patch.5319a7b0df42@nixpkgs.nixlore.dev>
In-Reply-To: <155194@nixpkgs.nixlore.dev>
References: <155194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155194/commits/5319a7b0df42645c324d70be95dbcc716ad0ed17
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the removal of python2 support for pyyaml, evaluation for versions
using python2 is broken. Mark the packages as such.

Signed-off-by: Rouven Czerwinski <rouven@czerwinskis.de>
---
 pkgs/servers/nosql/mongodb/mongodb.nix | 2 ++
 pkgs/servers/nosql/mongodb/v3_4.nix    | 1 +
 pkgs/servers/nosql/mongodb/v3_6.nix    | 1 +
 pkgs/servers/nosql/mongodb/v4_0.nix    | 1 +
 4 files changed, 5 insertions(+)

diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index 7c66d348ffb0..afe0890a8794 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -8,6 +8,7 @@ with lib;
 
 { version, sha256, patches ? []
 , license ? lib.licenses.sspl
+, broken ? false
 }@args:
 
 let
@@ -129,6 +130,7 @@ in stdenv.mkDerivation rec {
     description = "A scalable, high-performance, open source NoSQL database";
     homepage = "http://www.mongodb.org";
     inherit license;
+    broken = broken;
 
     maintainers = with maintainers; [ bluescreen303 offline cstrahan ];
     platforms = subtractLists systems.doubles.i686 systems.doubles.unix;
diff --git a/pkgs/servers/nosql/mongodb/v3_4.nix b/pkgs/servers/nosql/mongodb/v3_4.nix
index 666a92004b44..f5c49f7cf883 100644
--- a/pkgs/servers/nosql/mongodb/v3_4.nix
+++ b/pkgs/servers/nosql/mongodb/v3_4.nix
@@ -13,4 +13,5 @@ in buildMongoDB {
   sha256 = "0j6mvgv0jnsnvgkl8505bl88kbxkba66qijlpi1la0dd5pd1imfr";
   patches = [ ./forget-build-dependencies-3-4.patch ];
   license = lib.licenses.agpl3;
+  broken = true;
 }
diff --git a/pkgs/servers/nosql/mongodb/v3_6.nix b/pkgs/servers/nosql/mongodb/v3_6.nix
index 4fc9e3ea9062..b11e8520bee0 100644
--- a/pkgs/servers/nosql/mongodb/v3_6.nix
+++ b/pkgs/servers/nosql/mongodb/v3_6.nix
@@ -13,4 +13,5 @@ in buildMongoDB {
   sha256 = "sha256-EJpIerW4zcGJvHfqJ65fG8yNsLRlUnRkvYfC+jkoFJ4=";
   patches = [ ./forget-build-dependencies.patch ]
     ++ lib.optionals stdenv.isDarwin [ ./asio-no-experimental-string-view.patch ];
+  broken = true;
 }
diff --git a/pkgs/servers/nosql/mongodb/v4_0.nix b/pkgs/servers/nosql/mongodb/v4_0.nix
index 24349686fbec..867d0cd9ac19 100644
--- a/pkgs/servers/nosql/mongodb/v4_0.nix
+++ b/pkgs/servers/nosql/mongodb/v4_0.nix
@@ -14,4 +14,5 @@ in buildMongoDB {
   patches =
     [ ./forget-build-dependencies.patch ./mozjs-45_fix-3-byte-opcode.patch ]
     ++ lib.optionals stdenv.isDarwin [ ./asio-no-experimental-string-view.patch ];
+  broken = true;
 }
