From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] typedb: added test
Date: Wed, 02 Jun 2021 09:35:23 +0000
Message-ID: <125350.patch.985789b7ccbd@nixpkgs.nixlore.dev>
In-Reply-To: <125350@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350/commits/985789b7ccbde25d2e8599be8dd43e84bd5eedac
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/typedb.nix          | 19 +++++++++++++++++++
 pkgs/servers/typedb/default.nix | 11 ++++++-----
 2 files changed, 25 insertions(+), 5 deletions(-)
 create mode 100644 nixos/tests/typedb.nix

diff --git a/nixos/tests/typedb.nix b/nixos/tests/typedb.nix
new file mode 100644
index 000000000000..32130add61d7
--- /dev/null
+++ b/nixos/tests/typedb.nix
@@ -0,0 +1,19 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "typedb";
+  meta = with lib.maintainers; { maintainers = [ haskie ]; };
+
+  machine = { lib, ... }: {
+    environment.systemPackages = [ pkgs.nano ];
+  };
+
+  # enableOCR = true;
+
+  testScript = { ... }:
+    let user = machine.config.users.users.alice;
+    in ''
+      machine.execute("typedb server")
+      machine.sleep(5)
+      machine.send_key("ctrl-x")
+      machine.succeed("test -f ~/.typedb_home/typedb")
+    '';
+})
diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
index abafdc239324..69868543bf03 100644
--- a/pkgs/servers/typedb/default.nix
+++ b/pkgs/servers/typedb/default.nix
@@ -37,17 +37,18 @@ stdenv.mkDerivation rec {
 
   src = srcFolder;
     
-  phases = [ "buildPhase" "installPhase" ];
+  phases = [ "installPhase" ];
 
   buildDepends = [ openjdk ];
 
-  buildPhase = ''
-    #patch after unpack
+  installPhase = ''
+    echo "here"
+    ls -lah ../tmp
+    echo "--"
+    #patch before install
     echo "${javaPatch}" > typedb_java.patch
     patch ./${typedbDir}/typedb typedb_java.patch
-  '';
 
-  installPhase = ''
     mkdir $out
     cp -r ./${typedbDir} $out
     # add a wrapper script to $out that will move typedb to $typedb
