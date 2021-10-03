From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] keycloak: add keycloak.plugins
Date: Sun, 03 Oct 2021 18:27:55 +0000
Message-ID: <140406.patch.d8110b0e75cd@nixpkgs.nixlore.dev>
In-Reply-To: <140406@nixpkgs.nixlore.dev>
References: <140406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140406/commits/d8110b0e75cd576adb82f4eb4946ddb8f90c578f
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/keycloak/all-plugins.nix | 4 ++++
 pkgs/servers/keycloak/default.nix     | 6 +++++-
 2 files changed, 9 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/keycloak/all-plugins.nix

diff --git a/pkgs/servers/keycloak/all-plugins.nix b/pkgs/servers/keycloak/all-plugins.nix
new file mode 100644
index 000000000000..4a3fcd1cded0
--- /dev/null
+++ b/pkgs/servers/keycloak/all-plugins.nix
@@ -0,0 +1,4 @@
+{ callPackage }:
+
+{
+}
diff --git a/pkgs/servers/keycloak/default.nix b/pkgs/servers/keycloak/default.nix
index cd8373f0842b..6bd2d3afd28b 100644
--- a/pkgs/servers/keycloak/default.nix
+++ b/pkgs/servers/keycloak/default.nix
@@ -1,5 +1,6 @@
 { stdenv, lib, fetchzip, makeWrapper, jre, writeText, nixosTests
 , postgresql_jdbc ? null, mysql_jdbc ? null
+, callPackage
 }:
 
 let
@@ -55,7 +56,10 @@ stdenv.mkDerivation rec {
     wrapProgram $out/bin/jboss-cli.sh --set JAVA_HOME ${jre}
   '';
 
-  passthru.tests = nixosTests.keycloak;
+  passthru = {
+    tests = nixosTests.keycloak;
+    plugins = callPackage ./all-plugins.nix {};
+  };
 
   meta = with lib; {
     homepage    = "https://www.keycloak.org/";
