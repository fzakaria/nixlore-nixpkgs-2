From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] typedb: moved tests to installCheckPhase as discussed in https://www.reddit.com/r/NixOS/comments/no9ctl/testing_newly_added_nixpkg/
Date: Wed, 02 Jun 2021 09:35:24 +0000
Message-ID: <125350.patch.5f86c9e7d655@nixpkgs.nixlore.dev>
In-Reply-To: <125350@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350/commits/5f86c9e7d655a6e7770137a981fe63d315846ae1
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/typedb.nix          | 19 -------------------
 pkgs/servers/typedb/default.nix | 13 ++++++++++---
 2 files changed, 10 insertions(+), 22 deletions(-)
 delete mode 100644 nixos/tests/typedb.nix

diff --git a/nixos/tests/typedb.nix b/nixos/tests/typedb.nix
deleted file mode 100644
index 32130add61d7..000000000000
--- a/nixos/tests/typedb.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-import ./make-test-python.nix ({ pkgs, lib, ... }: {
-  name = "typedb";
-  meta = with lib.maintainers; { maintainers = [ haskie ]; };
-
-  machine = { lib, ... }: {
-    environment.systemPackages = [ pkgs.nano ];
-  };
-
-  # enableOCR = true;
-
-  testScript = { ... }:
-    let user = machine.config.users.users.alice;
-    in ''
-      machine.execute("typedb server")
-      machine.sleep(5)
-      machine.send_key("ctrl-x")
-      machine.succeed("test -f ~/.typedb_home/typedb")
-    '';
-})
diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
index 69868543bf03..c767b0616180 100644
--- a/pkgs/servers/typedb/default.nix
+++ b/pkgs/servers/typedb/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, openjdk, fetchurl, typedbHome ? "~/.typedb_home", fetchzip}:
+{ stdenv, lib, openjdk,typedbHome ? "~/.typedb_home", fetchzip}:
 
 let 
   typedbVersion = "2.1.1";
@@ -37,13 +37,13 @@ stdenv.mkDerivation rec {
 
   src = srcFolder;
     
-  phases = [ "installPhase" ];
+  phases = [ "installPhase" "installCheckPhase" ];
 
   buildDepends = [ openjdk ];
 
   installPhase = ''
     echo "here"
-    ls -lah ../tmp
+    ls -lah 
     echo "--"
     #patch before install
     echo "${javaPatch}" > typedb_java.patch
@@ -69,6 +69,13 @@ stdenv.mkDerivation rec {
     chmod +x $out/typedb
   '';
 
+  doInstallCheck = true;
+  installCheckPhase= ''
+      $out/typedb --help > /dev/null
+      res=`$out/typedb client`
+      echo "--"
+      echo $res
+      '';
   doCheck = true;
 
   meta = with lib; {
