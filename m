From: "Griffin Smith" <root@gws.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysbench: Add postgresql support
Date: Wed, 24 May 2023 14:21:20 +0000
Message-ID: <233826.patch.9a1e410fe66b@nixpkgs.nixlore.dev>
In-Reply-To: <233826@nixpkgs.nixlore.dev>
References: <233826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233826/commits/9a1e410fe66bc84c3dbe333233c3a25ce662fafe
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add optional, enabled-by-default postgresql support to the sysbench
package
---
 pkgs/development/tools/misc/sysbench/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/sysbench/default.nix b/pkgs/development/tools/misc/sysbench/default.nix
index 1e15c6ab0f2f..c845899beb16 100644
--- a/pkgs/development/tools/misc/sysbench/default.nix
+++ b/pkgs/development/tools/misc/sysbench/default.nix
@@ -4,8 +4,10 @@
 , autoreconfHook
 , pkg-config
 , libmysqlclient
+, postgresql
 , libaio
 , luajit
+, postgresqlSupport ? true
 # For testing:
 , testers
 , sysbench
@@ -16,7 +18,10 @@ stdenv.mkDerivation rec {
   version = "1.0.20";
 
   nativeBuildInputs = [ autoreconfHook pkg-config ];
-  buildInputs = [ libmysqlclient luajit ] ++ lib.optionals stdenv.isLinux [ libaio ];
+  buildInputs = [ libmysqlclient luajit ]
+                ++ lib.optionals stdenv.isLinux [ libaio ]
+                ++ lib.optionals postgresqlSupport [ postgresql ]
+                ;
 
   src = fetchFromGitHub {
     owner = "akopytov";
@@ -31,7 +36,8 @@ stdenv.mkDerivation rec {
     # The bundled version does not build on aarch64-darwin:
     # https://github.com/akopytov/sysbench/issues/416
     "--with-system-luajit"
-  ];
+  ]
+  ++ lib.optionals postgresqlSupport [ "--with-pgsql" ];
 
   passthru.tests = {
     versionTest = testers.testVersion {
